Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601380;
	b=gyN+aO44Qc10CCS5J9YwI17wkwVqaMpR6VdwRnQtDsBBuHZhf2AcqOOJF92um91Gqyqr
	 aVipVXeZnwdrdJ1cHA9FkTXIH6EAvUxg+LNE7S0orVnlV77XCkmcfsa9iXDSqrsR6bSLT
	 y+ZDilzIHlRtAunZ+qnJmS4Di0XkRhp5FoRXAg0V5ORaDSyhosbp5sd2LOdp5l2R+lNWX
	 81rsIdmowc9cKUXyt8TFy3b4RbGQfQNq7s2m59vmMPvMvUYoGS5T8rosuo96qKRO7TiiP
	 lH1hRvJttQDQ+B+YB3ipP+fO39ZnmBC/R1E4CSxjkiv74rt9LaNjVMMcmXMkLgs6xrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=fJWIiwKixpI5namsUaw6Em/YEk5k7gU8F36MTHVSVpw=;
	b=A8/LZNnfErwEjZksd48jgMI+lQTItttciNGege3zL7xX93Q/lQns67L81JetAjdxFDtb
	 Ws1xcCds9QRSqyC6zzReAbr6h3gZAHcxf9ft9cdndokVnTN7rgPZbwjvEl6TjFFRB2NUR
	 MrgqucYT4KeZaUJnBIzOimNM60vN38tEtZk+JZI3wEACmYT0WZ4jzhLxdj6drrlDOrr7M
	 NAH0Gfx9nK0jqh5gTVGoiarLJcjJjAW+xxnP87PnbfoJvqZwtROq7NdpzUvSp/u9/+Ddh
	 4LugweGEkHQbVhiKK1KKEbR6wn6Q0WH0+s5qsrpDNdfVobx2abH2GXubARK14+obFhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt5F6g+5;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA561606A338
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA561606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt5F6g+5
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso18228785e9.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601378; x=1798206178; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJWIiwKixpI5namsUaw6Em/YEk5k7gU8F36MTHVSVpw=;
        b=Lt5F6g+5R1IKBVDmnppDKb+t2reOsF16O616C3945dh1scJv9qW8apKOFsxBKFlsjB
         dIodhUtLgyGpj4AqGfRVbglF3eemtWqrW4IZuPxT0OXzvNwlzPQUTcrbkdAbSw1Q3S7b
         FSvUtzcO4WuMr3KMbHa495dF9P48cuOIWhhtvdnKjFXnBdALy+oTIvN6U2CH7kRYsB22
         XhwhJJnOPHBDAV9Y5791bTN0DQtyRuBRuMd4iQN1HGGsbqXTys+Jfw52dSVpZwvKqVUS
         74it0gri1zWgir8OsCIWanpLVp6dMSnIX85ixfQk3Weh8BOEMK7/jeYPM4PbrzVePYzU
         As+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601378; x=1798206178;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fJWIiwKixpI5namsUaw6Em/YEk5k7gU8F36MTHVSVpw=;
        b=jfJu4OV/4/3lqZ7FGZUa1oDc5ZFcJ2IhCP1URNTMYvB2iEhw7zm7IAXHf/ASGiqIF6
         cJhDkxOLysIWNuMGyKcYEBr2h2dkv9vliyqJW5X3r3FU4zOmj8jbZu5KOBWIHY3/ARmE
         gD7PfcBAOjhUc+3gtFwkhO7jyhbJPUG6CQT0IjvrGDTsEgVS5Y+0D3QYxpEpXS3NBc06
         MixSP3OQI8BS2nPedV6kCvNf+wEoBf/RFhMwdivMFdsBNpqHy3YNooili7HXeYuhJpwc
         FG13SUTjIq9GUMQh1Hhc5dFo+3TgzmX4obCk5pl8TIdKtrLt1IrXSAYf2Oa0vLI4PtGz
         aHSA==
X-Forwarded-Encrypted: i=1; AL+hErGALUw711lzQKsZ45n8Gz+c6MXt8gpK/D8Mtsn9DJ3S+ZV9wNqSIctFFVy9hhsbHR3pIJ/0tDRqekS+@vger.kernel.org
X-Gm-Message-State: AB4q+uEq0SjHsPRBzzXlhN9fxthjTbRNZUVoLjM5TEdTrtPjNHWudb+j
	jYgpbK7gde4D4eDipt4HwioZEKZTK5gineeDCG2jsgW/uNEOXMQhIKVu
X-Gm-Gg: AZFdTZft3uk18nd1D9sCUG6vTqCMW2TvA5ffFe5zxuSnghl7DtCfU9gb20LDUUhTYcW
	qJ6yD4GzH3Ekc0Wb+83GL4JSB7Ddcp6hKHrCPPRoQmrKbUlcmlkKVT1ttXF6zDS2PtvJUDSSVKy
	AOAYZUgc/nLzH9D2PB1BVqPCgQffoV732jhP9a8Nd3jXyqeRnmiklRh2IozAlxDwd2Z3Dg8Y8X9
	RqK9YM3c0X/txlA6loYfx44C6vQm3mfSXbwadSHZVqLU8Pa0OKsZkHtClpfOPY0snIanmmSnHnh
	3g5WqcCv0hlpptJxHmFASs4rUMCqRmX3Ce+zL31np558471+iZXDgz6SDyICdvz9QHc2AiHrNNu
	lAuEU5Ynjm1ugwagWZhVCkO1YuX3jzmH0Ky4tsx5Y6a90pYdpxa5RT1g3YiSl6zJITw9P+xR7+Q
	orruuRMX/5aWWCcA77OngrqlIYgijvSn7TINz148AQCCEhhtPQLg0dBlMQy7af/4fj+jQmibYx6
	jJu/84EhQNgTgPIP7mlbMdi4jA2yLF3jdeLBuZDJ2wWXWJ7U8lO2kaUDO2Dxh7C+G4YziMr1bWQ
	aQS7tE5zbEZ7Ed6rK+BLJ28VGUQvCZPgjnlcO6agvXA1KUGTs4a3l/+tCQ6o7z7mc1uux5OcaJF
	exrYAfuLWx+w=
X-Received: by 2002:a05:600c:474a:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bda5f73518mr36869435e9.33.1797601377978;
        Fri, 18 Dec 2026 05:42:57 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm350790605e9.15.2026.12.18.05.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:42:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 13:42:49 +0000
Subject: [PATCH v2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
 support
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
Message-Id: <20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com>
X-B4-Tracking: v=1; b=H4sIAFg4JWsC/4WNwQ6CMBAFf4X0bEm7QqWe/A9DSKELbKItaQnRE
 P7dwtGDHuclb2ZlEQNhZNdsZQEXiuRdAjhlrBuNG5CTTcxAgJIgSj6Da/aPeTQtOUtuiFxpaFU
 PpiwqwdJzCtjT67De68QjxdmH9xFZ5L7+9i2SCy50pc5SG6NNcWunPKDDaGLe+efe+C+4WF1JK
 G2HAr4F9bZtH12hTAH8AAAA
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601377; l=2354;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=iEOJgMRV66l3skJr5ayFlrtxeQo2nQ0C9Xg04u/FyI4=;
 b=RvO/xXsf2pwQ4+gzSc55JQUlmp0o4b8Y19NgBCxT2/j57F/rBA0slstQ3h8j6kG5+GFqN9BhO
 2WdrbPXxd7eAT13fv55rKzb3Jk2TTGB8W3siqwQdD0UJEfyqXwtQ8qy
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document the serial communication interface (RSCI) found on the Renesas
RZ/T2N (R9A07G076) SoC.

The RSCI IP on RZ/T2N is identical to that on the RZ/T2H (R9A09G077) and
RZ/N2H (R9A09G087) SoCs. The only difference is that the PCLKSCIn clock
source mux has an external clock input. Hence use the RZ/T2H compatible
(renesas,r9a09g077-rsci) as a fallback.

While at it, drop the redundant "# RZ/T2H" comment on the fallback
compatible.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
The RZ/T2N (R9A07G076) SoC has an RSCI IP that is similar to the one on
the RZ/T2H (R9A09G077) SoC. The difference is CPG mux lacks an external
clock input for the serial clk(PCLKSCIn), this difference can be
handled by cpg driver. Hence use RZ/T2H compatible as fallback.
---
Changes in v2:
- Updated commit description
- Used RZ/T2H compatible as fallback as IP's are identical and CPG
  mux difference will be handled in cpg driver and dropped the
  patch#2
- Dropped Ack from Rob for binding patch as there are changes.
- Link to v1: https://lore.kernel.org/r/20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com
---
v2
- Updated commit description
- Used RZ/T2H compatible as fallback as IP's are identical and CPG
  mux difference will be handled in cpg driver.
- Dropped Ack from Rob as there are changes.
---
 Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
index 85ebb3056066..b5a13700d5ad 100644
--- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
+++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
@@ -25,8 +25,10 @@ properties:
           - const: renesas,r9a09g047-rsci
 
       - items:
-          - const: renesas,r9a09g087-rsci # RZ/N2H
-          - const: renesas,r9a09g077-rsci # RZ/T2H
+          - enum:
+              - renesas,r9a07g076-rsci # RZ/T2N
+              - renesas,r9a09g087-rsci # RZ/N2H
+          - const: renesas,r9a09g077-rsci
 
   reg:
     maxItems: 1

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261205-t2n_serial_bindings-692b6f2a5480

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

