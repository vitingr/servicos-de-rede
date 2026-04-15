Obs.: As definições para o serviço “samba” no firewalld estão descritas no arquivo

“/usr/lib/firewalld/services/samba.xml”.
Depois de configurar o servidor de arquivos, pode-se listar os compartilhamentos
disponibilizados por meio do comando “smbclient”. Para utilizar o usuário “vitor.silva” para esse
propósito, de modo a testar sua autenticação, o comando descrito na sequência pode ser utilizado.
Na listagem, os compartilhamentos do cenário de referência (e outros, definidos na configuração
padrão do Samba) são exibidos.

~]# smbclient -L localhost -U vitor.silva

Password for [EXEMPLO\vitor.silva]: <SENHA>
Sharename Type Comment
-------------- ------ ------------
[...]
documentos Disk
imagens Disk
videos Disk
[...]

Para verificar o acesso em um determinado compartilhamento, como no compartilhamento
“documentos”, por exemplo, criando (enviando) um arquivo de exemplo e listando seu conteúdo,
em ambos os casos utilizando o usuário “vitor.silva” para o acesso/autenticação, os comandos
descritos na sequência podem ser utilizados. Da mesma forma como realizado para listar os
compartilhamentos disponibilizados pelo servidor de arquivos, é necessário informar a senha do
usuário especificado para o acesso ao servidor em questão (usuário “vitor.silva” no exemplo).

~]# echo "exemplo" > arquivo.txt
~]# smbclient //localhost/documentos -U vitor.silva -c 'put arquivo.txt'
~]# smbclient //localhost/documentos -U vitor.silva -c 'ls'

Obs.: O(s) arquivo(s) criados/enviados para o servidor de arquivos, também podem ser listados a
partir do diretório referente ao compartilhamento, como em “/dados/documentos” para o
compartilhamento “documentos”, por exemplo.