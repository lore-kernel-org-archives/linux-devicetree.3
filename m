Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197667;
	b=Zj2qrvGre/267Fs/m3khugvFQB7hS8RG40HgxTtZEmbOHLwp/SlvOPY6e+oidzc6+hm+
	 P03EkazYJk3hwGNTJL8L50evu7ASVNQ99x6IneQpvmCyN3ngyG6f/tk2J6+gz9x2eBjpF
	 yV2iZSYHeBYHvvF1BlukJZIUZiHDaI9FOd/VYCrZGUlw/WzI5/jXMIg7HiWEULFP+N1D3
	 8CNWjvOSmorrg5yj6E9F2oWx2m3132ex6kYIYeZxucaV+K9kExn18+imALWm45pQERdFy
	 nNBAKgN+TedYcRwfPv9PH0SZRIzfn0KmgmIbVoD5aajCYXsxxCgoEoHIVh62v6Ep7ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3ROW33TH/PUuQADX2Fq0JV3Rc+qX7aLxVPmUJy1waWs=;
	b=b0xUzSll3W5jCQ1mxfekeIt7OBuBbbuPchaCBl94UvThtz3DsTrTajHeukzgOcw6MTF4
	 D8Uhq5S3JUX5SuRDKo+8ddKYrve2NhaecxSEKMoIFQ9g9YB0+3U9jFrzEOQ9I99MWjRFv
	 AEQNJKrRjNxHA0ez4AVVPbFhVQjZ6KUL9lDpC9CZ3XgZ2P8nfnV/9tbayyoYiQmMnO9uk
	 Z9CTqpPL4unTbZrfjiZdPZVKReWJ60K3C9eP5wtkCKWx67ywauXWp4Xmdw1C5DL7j24pv
	 EZvNWOrqZNFl1UFsD0azOsKmmiPu8yJGu5qIk1Gm9dZy5GRGM0snEqTOBp2KixpvC9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSwq4WF7;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2159606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2159606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSwq4WF7
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55e785b41fso281969866b.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 13:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197665; x=1797802465; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ROW33TH/PUuQADX2Fq0JV3Rc+qX7aLxVPmUJy1waWs=;
        b=OSwq4WF7T8KbD4cAraf0IZTw7yYD8BOcAICsbflPdQjZQbb0ZeSdEep/G4fbvIv3C/
         /7fYvxLgKb68vqBNmSuQs514AFrEWK/dwynbpbaGlwLKdQArhi1Fl0XmAIcl6fqvctI2
         GyCJN6LD73cvdOeu5vWXG54+VjsQgj71rEwf5uPsfc9JeG88xbGDwtHd2SiumOfmnils
         hS2OV2q7Yt1mWVquaIJAuMhHHz4q/J62QJvTZf7FtwrW+BI3/LwZNmrwTzxszl2Vwtwm
         SIGkd0l1ZvK/3Cr8BiqnzaGciBPzNQlqFZ5mNkfQYa4xfCK8+TcPnGrtYV3u6pe1Epg3
         0Zww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197665; x=1797802465;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ROW33TH/PUuQADX2Fq0JV3Rc+qX7aLxVPmUJy1waWs=;
        b=ZaePzamauQOGgnSpvh59O0Ug6eya2iIoMSD9kZw5654gIKTyQfyomuotW6Bo2yoh2O
         Zz8PhYROX11StCAjcrbBUySEk7oLaNxMltFoZzVwxnAl2WzoKshOWrSI1gpTqCYDLIEw
         FfTI6J6T4eOlm6g7+zd27xYMGXXxFI2O1MZolE3/6LWwGlD12N9FZaeRylwwJSlWS6Sh
         sdK8+gACT66jarRWB58hP1ud7ngdl8m7dCjqpZDjV2/EzguZJEGTgLyBCx1SQ2yZbn/1
         JHHB2HXOnJDzxsDVKuJI3MVGmmYy7LLAZOZ2B2x7yYCtr8b6lLhwbF58N4b7OcEq2ZHx
         6vow==
X-Forwarded-Encrypted: i=1; AL+hErEisFdLovx0/7O7D6bPfeVOdC7hhmsL3WOHzWUqQ8i1xMcMA0sB7ix91YsvvykkAT7a1fmk+9htM9GD@vger.kernel.org
X-Gm-Message-State: AB4q+uF3KIhw/ZZoT6dG+056p6hJUkdJ8D7P0nrxwEoD45xcjpsv9HWt
	mLbEBq2lt9W0gbd3t4PXdUqCRVLygJMwM/MOHxbjrx7YYMyuAUX0MFE=
X-Gm-Gg: AZFdTZdfXe++zfzboeMMvojD4rkqGtgv3yVayhNhQlp+0bLRakvjGo8Nviv90vBKDGo
	GMHAV3cfoOb+Pdwsps3ZdxOuGVS+2y/RC6/6Vp8Bnbx+pB73JyJY9Umw7G4mEyGWk8AxTfL7Yh3
	EjOPbS2UytcsuFtWibqiiyKBnIS7evyDbUt11g9nnqkG0nac/cV/ga8ERnliVfTnxY9fxiKrtni
	qUM4ShoewR3QWqyUtj6XyeYpiscwRi6ZIkzWCERPjnWEd+mENy9IepN3y/lN8dxDvUrKVIPYJl4
	o2idMgTL4SZIWzRyifTaF3rEoE8RnJovkjP87eK94WQ8IIzW/L9/WOhZYlFj/sOXCL6KGdYU1gx
	bSjD1CI5qDjUW2v9o+jRaTLCYk4hja26APAvxItgfJL1DN1lHSnwlyQwRthswN39I7tVGOa2oep
	/gD/o6R+Rn0gFdO06qBDphQL8iKo6Vi88kQ/ZxRnxpBA99oW6Sc0UrPNWUOfMhsCISsMDh7fl1F
	ntlbtgEp/SHobiNGTsfHTBi/XXg03bJ3kueEiznEjj8/kVzsP2GmELvlr+dNLGoHKAll8vCiCUt
	qBUhyWhZVxgCACRCdzTkE0fROfRkIj0pLGNY6xHTfM8I3pceq+V/oVaMfXRrvave5IT97hNo5JT
	oRzyJDZ8h2AnD7l6Xqm17g/kNGlc+Lruw5yuEUAeVJAqW3/3bSgTlOKzYDA==
X-Received: by 2002:a17:906:f51e:b0:c55:e655:2b4 with SMTP id a640c23a62f3a-c55edb11f90mr275720466b.21.1797197664736;
        Sun, 13 Dec 2026 13:34:24 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56011595a2sm102867766b.0.2026.12.13.13.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:34:23 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] arm64: dts: qcom: sm6125: Enable Bluetooth on Xiaomi Mi A3
Date: Sun, 13 Dec 2026 22:34:20 +0100
Message-ID: <20261213213422.81366-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the QUPv3 UART9 node (0x4c90000) to sm6125.dtsi and enable the
WCN3950 Bluetooth controller on the Xiaomi Mi A3 (laurel_sprout).

Checked with CHECK_DTBS=y W=1 on all four SM6125 boards (no new warnings)
and tested on a Mi A3 running a 7.3.3-based kernel: hci0 probes, loads
qca/cmbtfw12.tlv + cmnv12.bin, powers on, and scans nearby devices.

Testing notes (outside DT):
- WCN3950 firmware download intermittently fails with "QCA TLV response
  size mismatch" (5/33 setups unpatched; 0/100 with Timo Könnecke's fix
  [1]).
- No Bluetooth address is provided by the board, so hci0 starts
  unconfigured until userspace sets one.
- Wakeup from suspend via GPIO 13 was not verified.

Supplies are placed directly on the bluetooth node since WiFi is not
enabled yet; happy to switch to qcom,wcn3950-pmu in v2 if preferred.

Prepared with AI assistance (Claude, Gemini) from the downstream DT and
QRB4210 RB2 / QRB2210 RB1 references, and verified on hardware.

[1] https://lore.kernel.org/all/20261212220803.571116-1-mo@mowerk.net/

Majid Hajiheidari (2):
  arm64: dts: qcom: sm6125: Add UART9 node
  arm64: dts: qcom: sm6125-xiaomi-laurel-sprout: Enable Bluetooth

 .../dts/qcom/sm6125-xiaomi-laurel-sprout.dts  | 23 ++++++
 arch/arm64/boot/dts/qcom/sm6125.dtsi          | 72 +++++++++++++++++++
 2 files changed, 95 insertions(+)


base-commit: 1f50819aee742e41d88a5fe7e4e3f87108e0eb40
-- 
2.56.1

