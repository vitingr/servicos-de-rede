# Na sequência, para o cenário de referência, edite o arquivo “/etc/samba/smb.conf” e, na
# seção “[global]”, defina as configurações em destaque (negrito) na sequência. Mantenha as demais
# configurações conforme a definição padrão do Samba.
[global]
  workgroup = SILVA
  security = user
  netbios name = servidor

# --------------

# Em seguida, ainda no arquivo “/etc/samba/smb.conf”, defina os compartilhamentos que
# serão disponibilizados via Samba. Para tal, adicione o seguinte conteúdo ao final do arquivo:
[documentos]
  path = /dados/documentos
  read only = No

[imagens]
  path = /dados/imagens
  read only = No

[videos]
  path = /dados/videos
  read only = No

testparm