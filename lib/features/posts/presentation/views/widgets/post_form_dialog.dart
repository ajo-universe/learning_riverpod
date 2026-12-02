import 'package:flutter/material.dart';

import '../../../data/models/post_model.dart';

/// Mode for [PostFormDialog], mapping directly to HTTP methods.
enum PostFormMode {
  create,
  put,
  patch,
}

/// Result returned when the user submits [PostFormDialog].
class PostFormResult {
  const PostFormResult({
    this.userId,
    this.title,
    this.body,
  });

  final int? userId;
  final String? title;
  final String? body;
}

/// Dialog for creating (`POST`), replacing (`PUT`), or partially updating (`PATCH`) a post.
class PostFormDialog extends StatefulWidget {
  const PostFormDialog({
    super.key,
    required this.mode,
    this.initialPost,
  });

  final PostFormMode mode;
  final PostModel? initialPost;

  static Future<PostFormResult?> show(
    BuildContext context, {
    required PostFormMode mode,
    PostModel? initialPost,
  }) {
    return showDialog<PostFormResult>(
      context: context,
      builder: (context) => PostFormDialog(
        mode: mode,
        initialPost: initialPost,
      ),
    );
  }

  @override
  State<PostFormDialog> createState() => _PostFormDialogState();
}

class _PostFormDialogState extends State<PostFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _userIdController;
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;

  bool _patchTitle = true;
  bool _patchBody = false;

  @override
  void initState() {
    super.initState();
    _userIdController = TextEditingController(
      text: (widget.initialPost?.userId ?? 1).toString(),
    );
    _titleController = TextEditingController(
      text: widget.initialPost?.title ?? '',
    );
    _bodyController = TextEditingController(
      text: widget.initialPost?.body ?? '',
    );
  }

  @override
  void dispose() {
    _userIdController.dispose();
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  String get _dialogTitle => switch (widget.mode) {
        PostFormMode.create => 'Buat Post Baru (POST /posts)',
        PostFormMode.put =>
          'Update Penuh (PUT /posts/${widget.initialPost?.id})',
        PostFormMode.patch =>
          'Update Sebagian (PATCH /posts/${widget.initialPost?.id})',
      };

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (widget.mode == PostFormMode.patch && !_patchTitle && !_patchBody) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih minimal satu field untuk di-PATCH.'),
        ),
      );
      return;
    }

    final userId = int.tryParse(_userIdController.text.trim()) ?? 1;
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();

    if (widget.mode == PostFormMode.patch) {
      Navigator.of(context).pop(
        PostFormResult(
          title: _patchTitle ? title : null,
          body: _patchBody ? body : null,
        ),
      );
      return;
    }

    Navigator.of(context).pop(
      PostFormResult(
        userId: userId,
        title: title,
        body: body,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isPatch = widget.mode == PostFormMode.patch;

    return AlertDialog(
      title: Text(_dialogTitle),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isPatch) ...[
                TextFormField(
                  controller: _userIdController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'User ID',
                  ),
                  validator: (value) {
                    final parsed = int.tryParse(value?.trim() ?? '');
                    if (parsed == null || parsed <= 0) {
                      return 'Masukkan User ID > 0';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
              ],
              if (isPatch) ...[
                CheckboxListTile(
                  value: _patchTitle,
                  onChanged: (val) => setState(() => _patchTitle = val ?? false),
                  title: const Text('Ubah Title'),
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                ),
              ],
              if (!isPatch || _patchTitle) ...[
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                  ),
                  maxLines: 2,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Title tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
              ],
              if (isPatch) ...[
                CheckboxListTile(
                  value: _patchBody,
                  onChanged: (val) => setState(() => _patchBody = val ?? false),
                  title: const Text('Ubah Body'),
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                ),
              ],
              if (!isPatch || _patchBody) ...[
                TextFormField(
                  controller: _bodyController,
                  decoration: const InputDecoration(
                    labelText: 'Body',
                  ),
                  maxLines: 4,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Body tidak boleh kosong';
                    }
                    return null;
                  },
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(switch (widget.mode) {
            PostFormMode.create => 'Kirim POST',
            PostFormMode.put => 'Kirim PUT',
            PostFormMode.patch => 'Kirim PATCH',
          }),
        ),
      ],
    );
  }
}
