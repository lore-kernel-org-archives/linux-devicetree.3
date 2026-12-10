Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914823;
	b=mGSI3CCBHrvHZdZ7zRUiilB09LOrgGyzOsNdbjNDXf8cU/nR51sxWlHRjdIlWzmIV5l1
	 CEZT63axBkEk9r9p2qYynxqwVyYBPI/VdIvfdS7gKKrO1oE6jbSCvnhEEHOPHqWB+yCCM
	 Jf6X9OERAA5TTYEhBR7yKirSAbrV9Flk/zijR224BWgQtnSSS7MVp889RMM0L1LvMapoh
	 yzqTIk5UK2Ykfb6sgzQtcqOpWi8jA9TZIECp9TwQWDI+4NlE+yjZl1Oxj6KpgAyFHNEe+
	 AAEBqJYMIsx/jZvW53DWxWg86kFLeDnkCzo0DbThS9hZuKbNEkub2BpSqhN/hUEPrrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eF72eubuUu4XCLpYrbK0Ad6HdnFZIgELRMxUzbeuaCI=;
	b=h3VBUH3XB73ixcZEqHpNISQPyrlAmD64+p1REspMxfTiWyWDEK4VIppJIEpnhSDigaYA
	 n3UsDhxMcmkM1s/GuSPcKbVEa2ZN7neTG7nUyAviqpxSmCy63Kqodoky014PA+CdQktpf
	 Cu7ZiZpRzHpqPTfvZjBWuK5+05SOLRNd7BMZr/dxLS+pRF+1EgNILPmaewr+hMPQuWxae
	 V1O8eoslqBF5kr1UigTUD+K/L+KBPB6+xwm2MIzSa6fSb2GWA8oTP0uNqG/YmXWEnn6Oc
	 vuo8w0AfNy4plVGSkai3mBQwu6et2/dKkjTeCaOSymhgVuyhClHEYBV8T8pHebJPtmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S88CSSkU;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14275606A692
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14275606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S88CSSkU
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso366018a91.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914822; x=1797519622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eF72eubuUu4XCLpYrbK0Ad6HdnFZIgELRMxUzbeuaCI=;
        b=S88CSSkUvOvCx7yCnu9wy0pVW607G3crbLlOoi9MeuC2Pp1i7ecxXkvjwSMW91zUvQ
         /VciLfvyqs/ftzk5WWWLfIqMzCH1sJEYERJNaZLlzdv70KptD8pfIGLrFCVnTBWG7Qtm
         b2DxLwvawtYKWqorkSDx7NcLs2TFcVqG6Rd7pFXGfM1wZzC3JERDjfeqtu2Lxhm7qPZM
         Eqy6Qlfe9rK75TkRY2zIy43hJVU0xOgnA6bHOpOAVF+AJEVjZ1NL2PJRm0VGkH489bYL
         KkInS4NrKHs/c3+u+e80CKq40VJ624/sqClzXElijZ7qj9TudZoiGYW0wrQfvXlAiYad
         zL2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914822; x=1797519622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eF72eubuUu4XCLpYrbK0Ad6HdnFZIgELRMxUzbeuaCI=;
        b=ulGW5/sd7DUuED2soG10HxA0Mgk2e8nCVXFI3IPCLBs+W2D0Rd51vCBkZdfHvj8jp/
         PIqJf5/iGl03AAuFFpAGTHUYeGhQmXHJh1heDgB5imP6kDgEO/VQIX9adqlogGiItMq9
         YJzFQw0ql9Dsjv3hCrfiYQtDRbCWe1uB3C4ev/fyMusgiJosXg0XRdhxSY1ap06E3cDY
         oEdj4zQXo45eAOZmWi6WvE5RJkL5V+qENF+otVssH9+3pcDwZA5u2AhssGrkkgDueZlI
         vmDB2qi4oLAZMVifMiJpk9lxCYtfVwPUtC/wyx/ufaHLWSoI0euzLzPQNVcG0rhB7sWf
         dzbQ==
X-Forwarded-Encrypted: i=1; AL+hErHEFzdPwqljsWbC8Zgd1bI5/jKJCsYKZIJQ1cFLWLF01I2VvHqt21opsz9Zjw1AvE7xNR6YlQmthuLw@vger.kernel.org
X-Gm-Message-State: AB4q+uH8clcxsyb2yivgK/xAOEYL2wh8aq58X09JswlL2uLGoL/iavpF
	tX7o/V1qbQ7bMWdJfMf261BxEAjsclujODIl0QTldUQI5Aiqf8Q1hE2w
X-Gm-Gg: AZFdTZetE47NAu3B+KXjdSj+aIQAx8LUJ7vriOZqr6vAp6oYWyJuLMMhldb+qyDlq6S
	Uey+03truZwP3ryfJNm4JTEliWShpXtv/DWKsMXp26QTVaDoRgeuGmAwE2oGr/+NmRDXx9OMjcn
	ZDcEcMB3cn6JISKl2vobKY1SiT/queHfkGOMfaKn/WoRBjqhMtCRP8GRKJyieY1Caubs06eigcd
	W64o6P0m4FZDcLRgmnz7TrUyHlWA6rKgLA0SbhRhHDL4mKE/zBa7f6WBao9tmMub4his4WWfK8k
	aRf/o5G3yIepDGn4WIjUICidmBqKRy0EBV6vOD5sPzE8Bqa8MmLfHzusra1jL5jIYndf9p6YXsE
	0bOUoJvFXqg6kWdanmRlcwdhcUK+7W/6ZB5otSq0duP1cttmARRqOygV0yvVuO6nnve8sr2Ms06
	sr6eKEJnPgRWg+297VQeRBs3TM+m3O1KnrUtAdkr823hyVYLy9TCP42nK7ZzO71+/hB4YeMCPLp
	ekWsBT+iTWquGkkErIMczihLQd2OQ/XfzJtYH7bhRAJUREbojikelaNh8GYGDTiNIMshlGnFm7i
	lOiHn+RgrQT/lKXCEj1Qsxd+6mHQ3wy3AyKxj4QNoTs8VabAzoBFO2biX1K11bzjoMTllsHI+q6
	BTOMaVDO/v/dVPT8vfvqrbMX8OIHy80v+RB5vhuuW
X-Received: by 2002:a17:90b:2d4f:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b86f73e64dmr6988424a91.45.1796914821610;
        Thu, 10 Dec 2026 07:00:21 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:21 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Thu, 10 Dec 2026 22:59:56 +0800
Message-ID: <20261210150003.853955-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Southchip Semiconductor Technology (Shanghai) Co., Ltd. designs analog
and power management integrated circuits, such as battery chargers and
DC-DC converters (https://www.southchip.com/en).

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..a0193e01486b 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1617,6 +1617,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
