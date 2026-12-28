;;; package --- Summary:
;;; Evaluating this file sets up an org mode hook that wraps words at 78
;;; characters like how email wraps words at 78 characters.  Also gives the
;;; function `wrap-like-email' which can be run interactively to make any
;;; buffer wrap at 78 characters.
;;;
;;; Additionally, it will also make the default output format of org mode odt
;;; exports `docx` because college professors are weird and don't want PDFs
;;; or, god forbid, a plain text document.
;;;
;;; Commentary:
;;; Viva la plaintext

;;; -*- lexical-binding: t -*-
;;; Code:


(defun wrap-like-email ()
  "Makes the current buffer wrap to 78 characters like email."
  (interactive)
  (setq-default fill-column 78)
  (auto-fill-mode)
)
(add-hook 'org-mode-hook #'wrap-like-email)
(setq org-odt-preferred-output-format "docx")
