Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950175;
	b=RB2ITI0C0W7NF9OHsjdsxBXswvw7ZfnnGpOWDzCKwUVzqZYbigWK+iJoDmDWBRvp7Cca
	 lmYM+RfRgxHmsXxlzg5CuLZhIcpgSUz7CUaGNHCIuxlCqiTgMdfWlWNVo2T4Iw9zBcS3X
	 V1UC4k2An4En+F4iuTRECSomNdVFlSYA0YhL3DjBNqrBw72OwuNTK1L2fVqo/7Sfy6EkN
	 IWIW/NRJWmpMW3iplFoE5A2yShUlbx9I8RYIic1SXLnKGwkD/UydCvTzvtqOU8oqNzYAE
	 7iO91reari/OaJujOsuBNkfoaSX2YUYdCbnEkpdpZN2aENy3slnJzJXh/wAI3RtK4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hdPA49NfNx8xQgYGXV4tjeN65o9OI7lEYWktagxS7ok=;
	b=YBNbcShxhnbFQ+B4yKWmKgJKJb/egMBMBhU9LW35dFeWfj53Em5BES5zgHvOG0TnnR5Y
	 4Pk0AxDwDelkb0KByl5W3TsX3w6sSzLOC3fW9VV7YeaM3KXKkFtR0fV2MfHv86xnYf9Nu
	 8HUI/NqzRAXk/hzjZ6xYG3cuN/LGSIAmxB4ZgKeEpWnrzlvEPXrbb6LcqmltFO/ZGayuv
	 siAwVKwOsbr68fPkg0nWV/tC5MJQeZCl2PC6SYqUhQY3JkvphucYXwDBZRzkHzRiz1Qeq
	 tp5u9PzRyP0Uv6jF7Zp2D4HcCsTlgSMoIdfSYp+WBimIk273u6UHqYhFT8JM86R704w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUppeI54;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA62606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 11:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA62606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUppeI54
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso4204986f8f.2
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950174; x=1796554974; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hdPA49NfNx8xQgYGXV4tjeN65o9OI7lEYWktagxS7ok=;
        b=zUppeI54lh++Ch4gTW0f7WKoQKlGu55ZHKCQ9ZVFR5dxAhX62PJdhw+KIc5pFDAXIa
         7DNk+rpWEAd2buj+CtX0dDCHNhV77pnkuwRuILPCwf9ySIZqqKAUt/yYLGtKxK1ebCEH
         6DILsI+FCgH5fa/c3+MYw4da5KyDRbdGTl5cBnUoKeScTN7axlFfBMS6pwJBYg/AbyH5
         K/qEIo/+MKS5VbQNZ+JQCck8teu8avq24utMFitpGLBnZaqZh9/D/ODHJSm0Ejnn8R1C
         cJa6kXqEpkX6gNdq5CIckch2WFzce4Ub3nzpHYHShR2r7YRRHQ1wcCtSU+UL+ZFbapZh
         jnfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950174; x=1796554974;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hdPA49NfNx8xQgYGXV4tjeN65o9OI7lEYWktagxS7ok=;
        b=cqp1XXq38mSyXJnsglqJQxP1ZDa6kIijum7cD3VBfj7XW5iV8Qve0UO0ntfSi8YenN
         gMpTF7HDLDJzz10WJRAL72drTyPTj+19tRgaPOgjFUVrTSkRrVDf6M5QFErUDAzZ3PzE
         Enqs8GznugirCzhnrtflRoWh2YofwQCjb0d6QhTwx1z6r9Qssm9qetapYsVVUCKd9aDM
         BM13NMLEkNj+svvtbolo8PS+dr+1n3+ZUjSI+xqiw7oFFKhdO/Uy3P99bwRH/rHjtp4m
         MhCERdUJAhE+PPDqApVaL4rb6AcMckiHVtc79tjl/rcb++3YkYKLjcAi37DGEThyh3XP
         vN/A==
X-Forwarded-Encrypted: i=1; AL+hErEwY6l00MsGMBaqiBo34Y0CD79/Gnc7606n6bjR0Xzw/5idSH6cuuHFwRQYuyy3/3eGqoCEc5zC9K5k@vger.kernel.org
X-Gm-Message-State: APuU4Z+zNvT6M3h+x+53012jr9cJVE6EPQrYUyejUj2ORMyE4fkCr+7e
	GmBNOtsF+VardzQlNr/lbGXYEAC449DSNQvNqaxqSMmWl34zE7URvG8D
X-Gm-Gg: AZFdTZfNmbslYnFIADwBKJaE3/+1fwIUIrUjgwkLb11UddxmGzeBsWR1s9amfUcsaNp
	I/xt4fuGNwKKQ3HR8msgTlFe/jscP7uPf0oRAJScrvoT3UggYXh+2XtuXoZIPBMfsRmb08QWSfk
	y2SU89c+Lq37tfTZs/JJO7ygwn/t3bpbal3nGWRd7qzCN0UEAZAmxPC848tCH+tmioR9dUsQa0F
	8wn9apRtbEloK+HTAs0OL2BLyM8kXoo0VEG5GHkflX7uy17C4wmG6Xu2ScGhJZzxP/FDU5H+tQ/
	Cgzf5kx+iZde7PqvRlREpoU/rmNYC2JZEvP21Pl21d+bbQ1lu41wy7VnlSXuyTpN0I+tLGfX03S
	XYg2FlLS5AqSWOabjDgqEkUMvxHgvltVpA8DvP/IqtnOItmWF2cgn2OGhLf5jHkqLWO019rf0op
	HIK3UzyaPtrppsQeS3WabAUeJ3xH2qhqf+rqr1AninHLVcwURUP8vUPGi7Uy7ZF8mBP94ZwxY4c
	9++kj/CgBFVarg6w8EXb53s40fZmznnmdO91j/Av7NBDjfob+Bjkkw08zUq2BwQ77gHysC/Fzd5
	LBUJI1n8zVkD5SVW04Yw1nhrrgDqXjspPJ3eNnJLPZOv1i6VSPYC/46dXaOHISxA
X-Received: by 2002:a05:6000:2c13:b0:491:fd47:5df3 with SMTP id ffacd0b85a97d-4abab02d216mr57346993f8f.7.1795950173479;
        Sun, 29 Nov 2026 03:02:53 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:47c2:6136:55cf:a49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm55888433f8f.56.2026.11.29.03.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:02:53 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v10 0/4] Enable USB2.0 and TSU on RZ/G3L SMARC EVK
Date: Sun, 29 Nov 2026 11:02:50 +0000
Message-Id: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAFoGDGsC/22Myw6CMBBFf4V0bUlbHimu/A9jzLQdoIkC6WijE
 v7dwopEl/fknjMzwuCR2DGbWcDoyY9DGlIcMmZ7GDrk3iXAlFC1lKLkTzLX8OmKG5d1i5W1GrR
 yLP2ngK1/bbHzJe3e02MM760d9Ur/VaLmgoORorGlcVLok5nygAMSUG7HO1tTsdnpqtrrTdIRZ
 OkKMBqq4kdfluUL/AxtROcAAAA=
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795950172; l=1811;
 i=biju.das.jz@bp.renesas.com; s=20261020; h=from:subject:message-id;
 bh=2/jYRA4WPh+Em2dezFyFKSG3TAI34GYttJrfzXD2ZtM=;
 b=BTLgcrUKehS506b7NJvbN4e7CbIn9B8IqXN1dPUHcPMLK6hK82+z0cuxz2LcMPWa2iEI6qAYl
 yELBmZ+/oOFCF9Zj4m3UOjGFPBKBo1eoUuMbkl0bCUP5VJeq76g0Ff1
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=yzD2T1OLS3lEYflbk64xhLlxhk75lZ+NoOtkTOqrlVw=

Hi all,

This patch series aims to enable USB2.0 Host/Function and
TSU on RZ/G3L SMARC EVK.

This patch series is based on top of [1]
[1] https://lore.kernel.org/all/20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com/T/#t

Patch#1(TSU) depend on [2]
[2] https://lore.kernel.org/all/20261126134826.46044-1-biju.das.au@gmail.com/

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Changes in v10:
- Updated the IIO channel to map to the hardware channel
  specified in the TSU node.
- Link to v9: https://lore.kernel.org/r/20261125-usb_rzg3l-v9-0-ea14d3ab8a53@bp.renesas.com

Changes in v9:
- Restored usb1_pins to fix over-current condition during boot.
- Link to v8: https://lore.kernel.org/r/20261104-usb_rzg3l-v8-0-ab109c4bd108@bp.renesas.com

Changes in v8:
- Moved patches from [1] and [2]
- Replaced place holders.
- Updated commit header.
- Dropped redundant nodes from board dts as it is defined in common
  board dtsi
- Dropped usb1_pins.

[1] https://lore.kernel.org/all/20260812141940.246223-1-biju.das.jz@bp.renesas.com/
[2] https://lore.kernel.org/all/20260925061617.127349-1-biju.das.jz@bp.renesas.com/

---
Biju Das (4):
      arm64: dts: renesas: r9a08g046: Enable TSU
      arm64: dts: renesas: r9a08g046: Add USB2.0 host/phy device nodes
      arm64: dts: renesas: r9a08g046: Add USB2.0 function device nodes
      arm64: dts: renesas: r9a08g046l48-smarc: Enable USB2.0 support

 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         | 193 ++++++++++++++++++++-
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts |  49 +++---
 2 files changed, 217 insertions(+), 25 deletions(-)
---
base-commit: 208b67eb418aa4470514b6ee919aee529c2e2a4b
change-id: 20261104-usb_rzg3l-16fe5cc8a82d

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

