[33mcommit b173a25da1e4fec3d85f614b1d10799bcd389162[m[33m ([m[1;36mHEAD[m[33m -> [m[1;32mmain[m[33m)[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Tue Dec 22 03:21:57 2026 +0000

    fixed sequence message issue it had the wrong size value in the protocal message also fixed a UI controller.html color mistake and reduced the transition duration to 3 seconds

[33mcommit 9146ab958f7525894416ac63134f06efdf25fa5c[m[33m ([m[1;31morigin/main[m[33m, [m[1;31morigin/HEAD[m[33m)[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Sat Oct 24 08:13:27 2026 +0100

    fixed a size mismatch wit the protocal

[33mcommit d5c3c56e347525d41e41e8f6c5713edcaca1d8b6[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Sat Oct 24 04:26:30 2026 +0100

    cleaned the ui

[33mcommit 490d46c51d6a3653e8ff019644a5fe9194a2b5a8[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Sat Oct 24 04:24:27 2026 +0100

    added a more sphistacated ui controller.html though it doesnt request the protocal from the esp32, this part should be implemented later

[33mcommit 37c8f601354ac34bc7667826c97c48066f9128d3[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Fri Oct 23 22:11:33 2026 +0100

    fixed the api requests for sendSettings and sendRGB

[33mcommit 6bb1b519a657f4a89b6a3a7bc880f870956b1d0d[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Fri Oct 23 19:23:23 2026 +0100

    added javascript protocol generation, made a websocket system to recieve messages and handle them the same way the UDP messages gets handled and setup a backend to provide the protocol to the front end to use to communicate with it, the frontend still needs more work

[33mcommit c5591d4d0d2f376f3de828f6536b1f23ca6f66d5[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Thu Oct 22 21:01:19 2026 +0100

    change the location of the data folder that would go inside the flash for the firmware also partitioned the esp32 differently, made a uplad_data file which uploads everything inside the data folder to the flash inside the esp32

[33mcommit 35431652cad6dd33bf5da684f761b8fef12c666d[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Wed Oct 21 16:02:50 2026 +0100

    added a color cycle sequence

[33mcommit 7fcceff34213b70a1e0fd6c69059834749168ef4[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Wed Oct 21 14:37:14 2026 +0100

    reworked the rainbow effect it supports changing values on the go

[33mcommit 1ccf07659c198c7ef0d1feccfc49e98dce390b02[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Tue Oct 20 22:39:50 2026 +0100

    tested and fixed the message manageder applied fixes for the protocal encode where encoding floats when represented as integeres makes it get encoded as integeres, fixed the wave sequence and added a feature to it as well

[33mcommit 3d0f8b4d4149c08ee74423022bf3ed0d9de42114[m
Author: waseem <waseemaltamer9@hotmil.com>
Date:   Tue Oct 20 16:10:13 2026 +0100

    writing the base sequence manager linked it the protcal event hanlder to the sequence manager to play the sequences, the code compiled not yet tested though

[33mcommit 5f59e0cf55387b4cc088078c45a837a007f13762[m
Author: waseem <waseemaltamer9@hotmil.com>
Date:   Tue Oct 20 12:17:27 2026 +0100

    renamed the sequence manager to sequence system because it is a system the sequence mangaer will be used to manage the sequences in general not run the system

[33mcommit 87be6600fc2587840c32a6b0b64a05a4c6b8775b[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Tue Oct 20 07:23:36 2026 +0100

    reorder the on_<network_message> function in order of prority that they need to be completed in, you free to re order them later on down the line again, please fix the sequences before you start componeting the rest

[33mcommit 5f4a50f5059a70fbc50485fdbc6bf41c801471d1[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Tue Oct 20 07:18:20 2026 +0100

    removed a printf statmanet that was making the animation slow when inspecting things over UART

[33mcommit c07fcf89dc64a873a16a6761ff9cb524d609c163[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Tue Oct 20 07:09:06 2026 +0100

    fixed the protocal encoder for the stream and also made it encode content without having content types, added the impomentation for streaming rgb values

[33mcommit 9f8e24f9700af89051cdc40c6a302475a5617f94[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Tue Oct 20 05:38:53 2026 +0100

    fixed a protocal size mismatch error that was upon decleartion and tested the protocal it works as expected

[33mcommit 682b71f5d65c68fcbe9b60781440d7c23738d35e[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Tue Oct 20 04:24:34 2026 +0100

    established the protocal auto generated and made the firmware accommodate the new generated files

[33mcommit 4f245b0ceca9de46e98357164f2fdc65626e9901[m
Author: Waseem <waseemaltamer9@hotmail.com>
Date:   Mon Oct 19 03:36:21 2026 +0100

    refactored the project structure to accomodate the new udp protocal

[33mcommit ae96ae01eea32f65e74a4e3eab850d9f6d178bec[m
Author: Waseem AL Tamer <107763849+WaseemALTamer@users.noreply.github.com>
Date:   Sun Jun 7 03:42:43 2026 +0100

    Add files via upload

[33mcommit 674024074438f8d4ece1528387a64b597a29646e[m
Author: Waseem AL Tamer <107763849+WaseemALTamer@users.noreply.github.com>
Date:   Fri May 15 05:00:19 2026 +0100

    Add files via upload

[33mcommit 18c8819d0b226659c55aeca09965d8b66377b96b[m
Author: Waseem AL Tamer <107763849+WaseemALTamer@users.noreply.github.com>
Date:   Wed May 13 06:44:14 2026 +0100

    Add files via upload

[33mcommit bf6baa757ccad749cb79abba9cbdba6e7b4e95dd[m
Author: Waseem AL Tamer <107763849+WaseemALTamer@users.noreply.github.com>
Date:   Wed May 13 06:43:53 2026 +0100

    Add files via upload

[33mcommit e83773b902cac4bc211bdec29ef50865c7f51699[m
Author: Waseem AL Tamer <107763849+WaseemALTamer@users.noreply.github.com>
Date:   Wed May 13 04:44:51 2026 +0100

    Add files via upload

[33mcommit 6f0f60f56645ed767ccf0a483537356b7a5908d1[m
Author: Waseem AL Tamer <107763849+WaseemALTamer@users.noreply.github.com>
Date:   Wed May 13 04:44:05 2026 +0100

    Add files via upload

[33mcommit 403a2d52830340b6148e7d296cf1bd8a0f18cd42[m
Author: Waseem AL Tamer <107763849+WaseemALTamer@users.noreply.github.com>
Date:   Wed May 13 04:43:42 2026 +0100

    Add files via upload

[33mcommit bafcc5b41638f4ae9848d604baf55962244936d8[m
Author: Waseem AL Tamer <107763849+WaseemALTamer@users.noreply.github.com>
Date:   Wed May 13 04:42:24 2026 +0100

    Add files via upload

[33mcommit 68855ae69e5729e5ee371f61b6cfeb6ce37e29c3[m
Author: Waseem AL Tamer <107763849+WaseemALTamer@users.noreply.github.com>
Date:   Wed May 13 04:41:54 2026 +0100

    Delete main directory

[33mcommit f56c019adf2620ce746088e7e9a4bde09ff6c66c[m
Author: Waseem AL Tamer <107763849+WaseemALTamer@users.noreply.github.com>
Date:   Wed May 13 04:41:47 2026 +0100

    Delete RGBLightingPY directory

[33mcommit e96ae1ed66d65c2cca86197ca714828e5b396eec[m
Author: Waseem AL Tamer <107763849+WaseemALTamer@users.noreply.github.com>
Date:   Sun Apr 19 00:26:20 2026 +0100

    Delete RGBLighting/main directory

[33mcommit 4437e89624e4a6a74eb02c0dd2e74ba2d2814c7f[m
Author: Waseem AL Tamer <107763849+WaseemALTamer@users.noreply.github.com>
Date:   Sun Apr 19 00:25:36 2026 +0100

    Add files via upload

[33mcommit 3279a08d412f01da823bfad0bfe31bd38d694826[m
Author: Waseem AL Tamer <107763849+WaseemALTamer@users.noreply.github.com>
Date:   Wed Apr 15 14:54:37 2026 +0100

    Add files via upload
