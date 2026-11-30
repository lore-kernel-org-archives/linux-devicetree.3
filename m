Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062773;
	b=XMTpMZUCP2glJlaqMDNZTBMMmwu0vHC5ItV/+uLfAcX03UHvmtCREbkD7xGeyAknZUDj
	 lPRwSLURBUvvbuCprBZbo/UB/XQT0+cIKpJkX/VlvnbYyfM1UVNt2vuePzVauVGEM5+E5
	 1SMxPvzndeZNv4ywVVqmU8GYcbo2KyF3gK+uIHwhvQlOAbcfMR5kp4ZKNL5z2wN70/kEa
	 LmOdngjQf71OdlGCPYUe7DGGeRSKYwJXFHB8/41vcXSoQiVm/krWWPSVp0AC2/rbtTAhV
	 i7baVKjScLwHv4xYXQfz8zrRtEak5KDn1DoYoPi0Ny3igDJ6ZBHMsC0m0nOGqLkcRaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VycSKEGXaQhsdVOHsAnJCL4O9AH5dHceowRcj8d71+Y=;
	b=n3BXQynzcvLbeJXhWIbQxRbo6zvT6/tZzy8t6V7A7d/92CfAXLOJPrKOy+TNuZ3UCdXk
	 4QgQFWS8jXhWUrAKg+fwtgrbssfQlAwCNYJp70aWfc0Se0JPHvNEztk4DaaxyAhDHQRN/
	 dibH3CLPOqME7VZ5N8JeGSkNqLbjR4oRDkujMNIs0jC65hpL1dXtiSBNJQc+bUmhMxdq3
	 guJbsNGxxXEvCr83NjKDWxXP26xnKbeEOoEqjr15SPpycTjy2jwRq+KN6NN1tl/YdL1rD
	 NfbZ6oGfnsRnAWdIe4hk+svxa1/tYfp5cOjNy64m/ZqcRnAxLOuUIROx13g+CN3QcNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gODPjQda;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6DE606A32A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B6DE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gODPjQda
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id BAB9D3F628
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796062764;
	bh=VycSKEGXaQhsdVOHsAnJCL4O9AH5dHceowRcj8d71+Y=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc;
	b=gODPjQdaI5vnTaM6fFWF1DdOy7VcwVNzF2PJt9ggTgA2l4Jf6fxmm/4Io32h8p+DQ
	 Uap1j4J3vQByVczTtgqwThILN+LACq7O/X0BR8wTEr31ZghG3pW4wkDRa4iKpmSSQm
	 X4UZS2Aw6y4Q3twNdQLJcBpFP2TiLrRFdi53sS+N1zsFVwydwINlKKc2kOZz+/zhqS
	 mO0j6wR+eeSUxah+nhe3sT9IMAFbidwLV+hBB07sb0J2fG6fmp4rNZVzJevyQsaeIK
	 2paEAzT3xIUEIIT8xeUED8ijIfvGE80IT3quVeXhjl+hfERsjJ8r/gp/+qsPaDc1dw
	 ddUv0rd61jHvoieCkEA6z81yhO8ANeQaBqie6OS4/+yzveT92Wa23TzpWHTxjhtG3k
	 hq3VruuEg+MDcnUw3ortlS4BvctOTIjz+BXZZmjLmZSeHe3whz03K34u8GmrjLi2bG
	 0lJmi+zg0jEp62u6T8XAh+lCnPIdKsenJgMUy0sNasGVpTmPu6cM4zBHDDDX2jLljs
	 L+3cDXbeuCqK9shtrRwEWpz7JiryUzhT1oY2VUwtqOPoHHonMx6r9c4xrm4D1BEvCN
	 OPKK8dAFKlzWEQrqbjvViLwgpk9se5lWLm06CYsSAs9K957OTcTsPhYMwHJJb4bqn8
	 5rl35jSKPnMUYlI+VtYgJw9w=
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso1668710f8f.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:19:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062764; x=1796667564;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VycSKEGXaQhsdVOHsAnJCL4O9AH5dHceowRcj8d71+Y=;
        b=FIHiUifpYJMhGnDSLW7pyfRJ+DWyjtQlTJuSJobBRUcOFVhS5pvSCQO+4CdQAOHzuV
         9MS+pkv/9yThMgFrFcenQ6uyhVC7UU/57wZvfSxvV7lOkLL2tI69UIFfRDKABLnb0Mct
         pukwgNfZympZITdWc9igaeybfTvnN7WlqwKiS5PMnYU4Hwa0M/VBT8XSD98gjOlhaFH+
         ebDeP9z6eCVGF+GkdiWFwhMbtcdJCz8JoyRT7fwf95+uaRSzFrL6VB8+6CsYGEMAajNF
         CGRilvi3AuesaXuJrWmO1iX6wi0t80P0Bn82qSRH6UIikqAyCEpytQwO8hQXaN2n815D
         YtOg==
X-Forwarded-Encrypted: i=1; AL+hErGZnBoihEH8tL4IPI8ljGGXrl527B6fzh71cwihvzN0jdXeOCOFse01Ju/KqKUhoK2NXlqi4FBC9qRX@vger.kernel.org
X-Gm-Message-State: APuU4Z87Ej7DC1IUT8kzS9Er8gqw1Dk4qCAi9Y0kO8HzEej0LMJZQkP+
	vNylCinjv4NKcaqUXhtj32YPfMM23hIEFnKafu4V0pAyxjPwSeIXbxEP+pQQyrO0pzxCiZKzG/k
	VnTRBbaFTvJDTac/wvWy9BwTPZdn098MZ6voPel24Lf1WCc6c4ugy1OJYuHdXv1FmwwGWiXj8u7
	s63t4=
X-Gm-Gg: AZFdTZfcjv5iwo5PW9aULWLMRkDmdm9WOzjLtBSKgx6CoMn6BX67rZktlcGyguiZRFd
	2vfdMpCI98RlpX2HrRyXEGlDWDHPRcSr3HEqvVld++2glu7y2jtH5KfrroUXUejRy5MGD8jYpNT
	aEPWDO6T+Km8unixYD5kTA1NI/VLQ1Y63/yBv3NfDeVR75fA+iZDzwIRY7oRn1F49oEYHqtPvCk
	WV1o/3+ycRXyhI6g8jO8kZU86RCtiHXVV2zFktELuU8n2KwBCLrA3IbA0Rg7zi1A8m11N3OSOEN
	2n2upTjBHI4DgbbcXoWveP7JC94e814vNGCZExdFQzCb9RkOyev+0jXu7CM49PGUj0P1yhL/PaL
	nFBeJjW/3/x4juED2S08pOkEaMGB1PU870ziMOdKw7jeBEabCt1mlk8ldYeG5afm5XQLLXFZfEw
	7I2xUd97VEPMYx/5p+1E5xMSlP
X-Received: by 2002:a05:6000:4b1e:b0:48a:f59f:8b70 with SMTP id ffacd0b85a97d-4abb4c7acf9mr63103627f8f.46.1796062764247;
        Mon, 30 Nov 2026 10:19:24 -0800 (PST)
X-Received: by 2002:a05:6000:4b1e:b0:48a:f59f:8b70 with SMTP id ffacd0b85a97d-4abb4c7acf9mr63103589f8f.46.1796062763855;
        Mon, 30 Nov 2026 10:19:23 -0800 (PST)
Received: from [127.0.0.1] (ppp-93-104-161-9.dynamic.mnet-online.de. [93.104.161.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm66186067f8f.42.2026.11.30.10.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:19:23 -0800 (PST)
From: Tobias Heider <tobias.heider@canonical.com>
Subject: [PATCH 0/5] arm64: dts: qcom: support HP EliteBook X G2q SoC and
 panel variants
Date: Mon, 30 Nov 2026 19:19:09 +0100
Message-Id: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMBCE4Vche3aTbgWNvorxIGWUVUObLhISw
 rtb8TbfYf6FDFlhdK4WypjUNA4Fsqso9LfhAdaumLzzB5G94z4x3jqijfHFlspk8a6R2iH444n
 KMWXcdd6il+vf9mmfCOOvROv6BZQM4ix2AAAA
X-Change-ID: 20261130-hp-elitebook-split-1205140ec279
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Tobias Heider <tobias.heider@canonical.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2260;
 i=tobias.heider@canonical.com; h=from:subject:message-id;
 bh=NymPQEyySX+jN9q+FZUVRpaA3td7Uh56y7SpNC6H8as=;
 b=owEBbQKS/ZANAwAKARNJjwMsz+naAcsmYgBrDb4lgMhkK06k68E19Oc0zz6XMgBg2IM6oDypZ
 VsCsZ4qpLCJAjMEAAEKAB0WIQSbaT10QIAuim/4A94TSY8DLM/p2gUCaw2+JQAKCRATSY8DLM/p
 2jODD/9q+iAVFGjvkB728Ct/vLhH4gloBbtn2U+EqQskgtML/RvkxbGX+eqFmeGyQM6kIddpq49
 kJ+J3m9cBSNSJMsT/HRcyGgGu9LlgU5hTzfz0ZMxm+9qf59EGF9a+kH6yzWhuZRRSTQ5z4u6UEC
 10fK5ma+yXTdOYRDdJJ/CFFmaBxUcgfleeyC9ya73242HWNZk+i9DN7PGosNIx2lD2tV/yFHEId
 I+CK3mOaj7F1HHAsIihUQtVPH0gp4LdABz4UVkObFauVaeGmC95ceGusgzN5FD6ljCCtxRI1GIM
 wBjv/sOyfF2E/LXs+Vhyp4pe669IPRIXfRQcnjrByqth/kF/jX0PmQyNgx0jvsIlVALqlElXuXy
 sNxdCiZwQgAPU5KxSYuT/CmnApxLZMJGtEOF0Hwg9ZPibRwkpeyQGNNwKLGTUdVOdab3vWysdZP
 5GfCdugtKL8UHSkDNIZKjCPv5zbx5+gBa2+hus4HwtOSM1oS2VWvsyzUW4M8Ydxa/LOSHCvg4lS
 Vfq9S9KtO1kAJAVGUlA0CSCaxwBnLOcrfuMBiGeeuEBPmqBa3BnuXhyQ0lJLsuwGG8osFX7PnOe
 6HDxkXyyKhDxJ+a3VsL8OQAyPqjL2iMmt+mgfkw5niSB8Sl7jWvUswRbkhVU71/sXtVgPAf8cPB
 FD9Ds7vCy3DzMeQ==
X-Developer-Key: i=tobias.heider@canonical.com; a=openpgp;
 fpr=9B693D7440802E8A6FF803DE13498F032CCFE9DA

The HP EliteBook X G2q 14 AI is available with Glymur and Kalambo
SoCs each of which ship with either an OLED or an LCD panel.

Move the shared description to a new x2-hp-elitebook-x-g2q.dtsi and
add a Kalambo LCD variant dts which shares most of the layout with
the existing Glymur model, but uses a Kalambo SoC and a 1920x1200
eDP LCD instead of the 2880x1800 Samsung OLED.

I also changed the compatible name of the Glymur device to include
codename and panel type to keep the compatible unique and specific
enough to determine the exact model and renamed the dts files
accordingly. The old compatible was kept as a fallback for existing
consumers such as QSEECOM.

UKIs as produced by systemd-stub and stubble match HWIDs to the
compatible so it would be nice if we can uniquely find a matching
device tree by looking only at the most-specific compatible, but
I am open to alternative ideas or naming schemes.

Both the Glymur and the Kalambo variant come in LCD and OLED
variants so we might eventually also need Glymur LCD and Kalambo OLED
dts to cover all of them. I didn't add those yet since I don't have
harware available to test them.

Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
---
Tobias Heider (5):
      arm64: dts: qcom: Split HP EliteBook X G2q into a common dtsi
      dt-bindings: arm: qcom: rename the HP EliteBook X G2q Glymur compatible
      arm64: dts: qcom: Rename HP EliteBook X G2q Glymur variant to -oled
      dt-bindings: arm: qcom: document the HP EliteBook X G2q Kalambo variant
      arm64: dts: qcom: Add Kalambo LCD variant of the HP EliteBook X G2q 14 AI

 Documentation/devicetree/bindings/arm/qcom.yaml            | 13 ++++++++++++-
 arch/arm64/boot/dts/qcom/Makefile                          |  3 ++-
 .../arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q-oled.dts | 13 +++++++++++++
 .../arm64/boot/dts/qcom/kalambo-hp-elitebook-x-g2q-lcd.dts | 14 ++++++++++++++
 ...r-hp-elitebook-x-g2q.dts => x2-hp-elitebook-x-g2q.dtsi} |  8 +-------
 5 files changed, 42 insertions(+), 9 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-hp-elitebook-split-1205140ec279

Best regards,
--  
Tobias Heider <tobias.heider@canonical.com>

