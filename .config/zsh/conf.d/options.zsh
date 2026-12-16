# ディレクトリ名でcd
setopt auto_cd

#普通のcdでもスタックに入れる
setopt auto_pushd

# サスペンド中のプロセスと同じコマンド名を実行した場合はリジュームする
setopt auto_resume

# no beep
setopt no_beep
setopt no_hist_beep
setopt no_list_beep

# Ignore case when glob
setopt no_case_glob

# リダイレクト(>, >&, <>)で既存ファイルを上書きしない
setopt no_clobber

# OSX濁点半濁点
setopt combining_chars

# 語の途中でもカーソル位置で補完
setopt complete_in_word

# 拡張パターンマッチングを使用
setopt extended_glob

# ヒストリに時刻情報もつける
setopt extended_history

# Ctrl+S/Ctrl+Q No flow control
setopt no_flow_control

# 明確なドットの指定なしで . から始まるファイルにマッチさせる
setopt globdots

# 履歴検索で重複しているものを表示しない
setopt hist_find_no_dups

# 同じコマンドが history に存在する場合は古い履歴を削除
setopt hist_ignore_all_dups

# 先頭が空白のコマンドは履歴に残さない
setopt hist_ignore_space

# 関数定義を履歴に残さない
setopt hist_no_functions

# history (fc -l) コマンドを履歴から削除
setopt hist_no_store

# コマンドの余計な空白を取り除いてから履歴に残す
setopt hist_reduce_blanks

# 実行するまえに展開結果を確認できるようにする
setopt hist_verify

# Ctrl+D -> use exit or logout
setopt ignore_eof

# コマンドラインでも # 以降をコメントと見なす
setopt interactive_comments

# jobsにプロセスIDを表示
setopt long_list_jobs

# --prefix=/usr などの = 以降も補完
setopt magic_equal_subst

# メールファイルにアクセスがあったときに警告
setopt mail_warning

# ファイル名の展開でディレクトリにマッチした場合末尾に / を付加する
setopt mark_dirs

# globを展開できなかったときのエラーを無効化
setopt no_nomatch

# ファイル名の展開で辞書順ではなく数値的にソート
setopt numeric_glob_sort

# コマンドに / が含まれているとき PATH 中のサブディレクトリを探す
setopt path_dirs

# 8bit Japanese File support
setopt print_eight_bit

# 戻り値が 0 以外の場合終了コードを表示する
setopt print_exit_value

# 出力の文字列末尾に改行コードが無い場合でも表示
setopt no_prompt_cr

# 同じディレクトリを pushd しない
setopt pushd_ignore_dups

# Replace 'cd -' with 'cd +'
setopt pushd_minus

# pushd を引数なしで実行した場合は pushd $HOME とみなす
setopt pushd_to_home

# シングルクォートで囲まれた文字列内部で `''' をシングルクォートとして扱う
setopt rc_quotes

# rm * を実行する前に10秒待つ
setopt rm_star_wait

# 履歴を共有する
setopt share_history

# URL文字列を自動エスケープ
autoload -Uz url-quote-magic
zle -N self-insert url-quote-magic
