Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125109;
	b=1kKn581Lh41vhIOf8e2JZR4MhF7T++p/+wO4hD6advz01prNVlKwLQ/UVEGZ/TpuYfHy
	 2me3jHb/GWagNBAyEj6SjV8k5NqMU5blp/9plHjn+uDN95yJYBGZb0aJfVpZ9Tpl8vKU8
	 aF+EDT9Fu2DcEkhsIJPKZBwymqGE170B0PG3SP9wPjzg+/IcwfVnU7SPq6sHkFTpTb+m6
	 dWyyN02zKc4/TJDbPLfppIhBpIE0IZhIVVMmS2/60laOBD11IPqUMBCbehlWcd3vuhiee
	 1pKhWiGwNQv5EFBp7sAXZoFuwu5VAwaZntGyy2yfNqUrYFiKGr0oMeRj32FRow02W7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EjYkY5SV6dnMpQiHz5R7RIq7zh86Gm+lCI+SeLIeZ3M=;
	b=F/9WRpSXuDktTpnbdQYV7ioQqJjgX+wAL/XSh2Mmq0BfuRBePryzcNESeULaLkGK1/78
	 s16DAshBPD1wjsfZHMX6ZKfjLloyUq4jLTO2zbEH3JwAQviDAzr/k/+8gy7Xy5O45AxON
	 xXvHbTe61ZIStekojzQoK74euordMtAh3Bk1S2tzo+SRqa1VaYOABiyZCH5WIcWvSPfvQ
	 f90P3hOXSJvIzD54Arl4AVU1+/7LPyXgOvaBGaxQyjBIie+3fuLvsd1jtoJmvWH29wWXQ
	 EVgt9bL+a0iKHRpA020yRQBgDogIIe+BdhGkMdJMauc6AhqTbwONHthYp9SClSZRvSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgU8crIs;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBE8606A692
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 15:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBE8606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgU8crIs
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso5231427eec.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125104; x=1798729904; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EjYkY5SV6dnMpQiHz5R7RIq7zh86Gm+lCI+SeLIeZ3M=;
        b=rgU8crIs2ICln3ytJtN1WpfLV9hX7kNv2ziVH/BwzziByQpb0PK1xAZ9rshe3FBa9a
         I27gn0x/hXX/QdjPkh8k5pXiXMpvsub6unFY/0hZBJJCznXw8vbOZg5folEW/IAtiymr
         JIrjmErHiQeJQ8UlpfN4rlU2x91+AzR1mJ9ZPQpoGyFP9dSV0L9QXk7bSxgC8wNTgCG3
         AluTtUiASLiMAcxYCvyUYUZgHtFbsPFQgvnQ/JKxOd4TLO5zUGrm2ka9+r/ffdUHWknn
         9ZHZfJllKBo4lYmLAZXpkvIqpFjck/V4iYbmCbpKeep19o13uG4p1GvSK7tkLg1FCvc7
         fOXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125104; x=1798729904;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EjYkY5SV6dnMpQiHz5R7RIq7zh86Gm+lCI+SeLIeZ3M=;
        b=G5vf4aHX5Ibnw2vMvcPjUMPJTQ+4uQTjfItmJFHLEAE6JQ2DrgD2tznF3RqYElll16
         9YL9vsu11xUBTm30lKoC0eRDmW5EcxmOL+6eiVTmRZumdTgDdlpbVoWfSZ1Be3KkVI5n
         yjNuvty8Eaau1MsCM1iHiA4R0oS2yaukVkTKAjH3+jHj7SQJgmqSxQ9y1K6letk0hA0M
         4HQ8FLek4L36wZgIP5H18hcT68QDMxZzuelQMave1L03eu3palNr1GdBGoBRNVALemoC
         ladjKJrx/gWTGXdJlpIrDiUvlXREj0H+VpLWhLvZUzkDZHlU58jlIsIWWFIG80WT7sJU
         w/Zg==
X-Forwarded-Encrypted: i=1; AL+hErFxg/mRDE7ZMmnRXHqB54pWLvnb09UiGyK424ThRs06sKfcQg0iREdzKQwBqxxn91Qvz/3TdzG4RqKN@vger.kernel.org
X-Gm-Message-State: AB4q+uGxbJKcfjvioiWEQk4+VOSwH7uK7fwHzom2bL+NjkQehpL3DoMi
	lgfmm4iavz7AgnE4gm8Kfh7NHKGdssJ/kADUSoiqhltimvPcfWnMH2ax7NMHXtQO
X-Gm-Gg: AZFdTZeZIuXX2L8MJZLQOtTn6u9maFuYrIdWryy0nakzWX4vO4gllmnMYOv8TpiLPKx
	3DqWOAkbBn7emW2qwwFNo9fo0PMopFQpJJ5Gb1pdRYGF3qsVbeYxlGiUC2oYzdwINdLvnilm+z4
	CIFaaNT5sUNFAZEdKeNdnUMK0bdY9LAPtHpM40qTqEPfiO3mOEYFAtKPOCjXAC4PaKe6Tvhich1
	MAA2L69bqf9ArHo60gjjLdf4JUOEkeUzuP9iuLTxWCZGH/Z/4wnGB5iKBtr7WPuIbZCkurMyVaH
	N+rFG0r69JmPzjutMAckAQYIwYrYpHxAygqaf9rWToVy1Tn/crv1SdQERUf8P/cHiDjDT0ktIzt
	BYqBBFukPzsjWnmj4pvjGNouiarj4wChUtdE09X1DFVQfR0n2xf2tA+aRTqKHdm5i6TFLewNUr1
	hjx13d9VhQbgftit1+cppaylGezRHOPIS21N+DET93PYUaIchEbJhnz7rR/5JyTpBGyQWRx6/U5
	gAfsSd/WXNWq23B5Ea4WpFOsj/4FkHFnF1xWvOkTiO6FJ0JkUeZKyIfLIVMHY/HLLWRwQmFm3lg
	NKlN9ZudYxtjpkxaWK4FJGF5Ut2nx/DD84HwT2NbgLTUTNp3we2STCZwmyK/
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr13052164eec.1.1798125103888;
        Thu, 24 Dec 2026 07:11:43 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm52429379eec.18.2026.12.24.07.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:11:43 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Subject: [PATCH 0/2] arm64: dts: qcom: sdm630: Stop the MDP OPP table
 voting for bandwidth
Date: Thu, 24 Dec 2026 12:11:36 -0300
Message-Id: <20261224-sdm630-mdp-opp-bandwidth-v1-0-1784b7bd0b46@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTsJtLUxXsW4oJ1RxoTSdEBJC
 Hen6vIt/t9AuQgrXJsNCr9FZUoV3amBOPTpyShUDaY1vjPGodLobYsjZZxyxtAn+gjNA7rorL9
 QPFsKUPNc+CHrb327/61LeHGcvz/Y9wPrKtU0fAAAAA==
X-Change-ID: 20261224-sdm630-mdp-opp-bandwidth-4c4368dc53db
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Dang Huynh <dang.huynh@mainlining.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798125099; l=1888;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=AB+LxaFO3uQOSkZwQaeVWhMVNHc6VSbWw3q3OVOI/+Y=;
 b=sxVbBvnNtSkfIhrL17P0u4VvMPc2HwjHsRhWyATZjq2ja6eAYWvZU4asaP+Pa52/BxJ7f8gI/
 HROdQ6wvcBMAN/xOi7UMJesfkbNpQjOrRDdt2S4hV71ypDAXZjdkins
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

mdp_opp_table ties a bandwidth on the MDP's three paths to each core
clock rate. Since commit 811c38907eab ("drm/msm/dpu: Drop sneaky
dev_pm_opp_set_rate(0)") these votes are not dropped when the display is
off.

The DPU driver votes on the two memory paths itself, and drops those
votes. It does not vote on the third, which the MDP node names
rotator-mem but which goes from the CPU to the display's registers. The
vendor kernel votes on that path from its display driver [1].

Patch 1 adds this path to the MDSS node as cpu-cfg, with mdp0-mem, so
that the MDSS driver votes on it, as on msm8953. Patch 2 drops the
bandwidth from the table.

Tested on a Motorola Moto X4 (SDM630), whose board file is not in
mainline yet, on sdm660-mainline's 7.3 kernel. The highest peak the
display's devices request, in kBps, from interconnect_summary:

                        mas_mdp_p0   slv_display_cfg
  before, display on    6400000      160000
  before, blanked       6400000      160000
  after, display on     800000       153600
  after, blanked        0            0

The nodes' totals do not change yet: the SDM660 interconnect driver has
no sync_state, so the boot-time floor stays.

[1] https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/arch/arm/boot/dts/qcom/sdm630-mdss.dtsi#L184-L195

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Fabricio Akio (2):
      arm64: dts: qcom: sdm630: Add interconnects to the MDSS node
      arm64: dts: qcom: sdm630: Drop the bandwidth from the MDP OPP table

 arch/arm64/boot/dts/qcom/sdm630.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-sdm630-mdp-opp-bandwidth-4c4368dc53db

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

