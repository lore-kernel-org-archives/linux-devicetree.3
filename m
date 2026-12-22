Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945935;
	b=jBp4rIOwDt9xpXPfEMzAiz9IrMnnitm6+tE0qMOixsGxq97P0gzMaGdUlDTYLStKXIic
	 bbqPyN5935r58kbTzPwZbEplFhDF25RmBkt5GPrZpe7w+YadatPeV8jVr8kTCejXO4GBq
	 0ytMItYlqXdGrMxeC56iXTkj9R4ov6dkRZqudUd2e9tDwuRPFb3SzQmL9bhOr/IJtMYJ5
	 JXCeQ1ebdg9NsbXldZywWksC6GBAGprjZc2yrqRb1pVy5lr8zLHb8TUSnGqoRWG8u1Nz5
	 xjNoz5Ey6uUTK7V/sW2NcvBCxHwoBpCCtz5qZmqh77i043uplgAF97E154Bch9Cunjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rYXCGryUTDqdkxyw2bGvBXn6WUl0ZVKIgeGQdmY69So=;
	b=GuRnJKmYBFilHYDMzq0GBOl11ZKeoSCAP0Bl+e9Zp6odUQMrMVg7S2kZm1NbmQx9S433
	 DbCRxvxGUjEcuKmKanNfQod9vrOf96FlcJnWfe0OrWdSBr7rLdtJUTJ9rkrcfFnmRXLdF
	 TcWWU/5vi/MJoNDt20fWXgqJAEDKwSy7xh7tQt6o0nAKOukOSPtbBGK4Xah0lm7Nxmxyc
	 7TvjUWikaugyLYGiJ6Y1VNdZU/efu1sIucrJYOlhqWMf60Y2g1caFslc9vAOnwZ1OSUBW
	 hWFzV91Xc9DLtnKdh+n+FIGmk8++pSnWK9vns5UbgjQiBkffuD88Bm7CcxCeCBYNzlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf6dV+fT;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283F2606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 283F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf6dV+fT
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8dfd7870927so483011b3a.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945934; x=1798550734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rYXCGryUTDqdkxyw2bGvBXn6WUl0ZVKIgeGQdmY69So=;
        b=rf6dV+fTkJTVDPdlxY/WfMaauSVMkYMhC8KSrWWE1Dyw1zhSTwTLKXa/Z9I4q701Tr
         30is40TzWqMhaMIjAVIevYHSCxqUsLPej3DP2RYqoV8p/LptI8TOe3n9CtXVpApYB1nG
         FH7clcE5olqK9YvqElo+GgYDKjQ5z2KESCAhyUvxJs07kH2rEFqWTUONfIdabKcCrNQ+
         06CAeTKTQa0nTKE6uSbAz4htN40x1W+d1uzKztB1JIKlDXe4UWnQioDMAzZDqEJ3Wi2j
         +HfVJZgCKSlPj/qb+RT6Y5tKrSYxMTHAPFYf8M1lBECfeuwDpSlWoChZSaRUywiialS8
         +SrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945934; x=1798550734;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYXCGryUTDqdkxyw2bGvBXn6WUl0ZVKIgeGQdmY69So=;
        b=rTKKKdeKScwxbmleDOVtyllD1znCOKUH135+pWN7dD/pyzQiFKh0U+J+TtcUZz/6ta
         /iewqigQvppfpayFwfmpXAFAqMT/puL0oHeDp5dsGXtzLyGR6wLe6k9bbGiRX+gUidPn
         XqRxG6AcFG4xcq7VpF+wPd06LJ59LAeNRuKxU3oiGj9I8YcGFJf5o1JW+IONLivT37HC
         zBIJ2Jxs8yMM0w6nKqH6P+c+EWOE9WIJ22UqZLnAeVkp2qSPe8/7F5QKm+IytXUFNkZ+
         FvFoIceSgGXF2Eg59Y9x//N0cykxeRizXwa++nW1HbNNpmUtDszigX8JS3UJChPyj0eu
         a50w==
X-Forwarded-Encrypted: i=1; AL+hErGvwmfhlmdUqetbPu1p6xIpnlBdU1valRw1DHGFTqEaFPU2m1qcYUVHsTeR5H2QItZB3gTq72cwoi3Y@vger.kernel.org
X-Gm-Message-State: AB4q+uGcUY9JGwNjXijQSquMFk19QkDFJ+nBpZXn83KVI7EptNpWDitV
	4LP58GFY8ObFWTYrlhTiCEQSE6O2sVgN3vweYaCrH/xdnPY+xEes9OM0
X-Gm-Gg: AZFdTZdLKY7zTs5hTk0ddunqzA7HzWKXCkMp7+iWc9mHXSt/N976jSuUnFThK/3tW52
	m9D/uq32qdC4kmiXF+nso7Z/vyQHqL7sgfOFQtxNIszrOENyIuRMwqx4DGT/G7xHMlDfLPIBRuv
	X28hA/M9NV3ybqgZEpG0WqsSZC2Ns6jv3gWuwUlQLglH2KAwCOXot5zPaZXVt2qI9/P1MW1V5mo
	qD42t+6O/uTyydIW8ryS1GdCFSItRbZzT/ZpdkbpegxQVBZCeJzfkdG2Za0B4jrFt7UFYtCDZNB
	8juOXo3wBFTS1yTIW3dSsXSllwnzNIfhMHWn+RRK1PTuiiDDcLtVUtBzxuk+E2hSb8NPkpJ6cyM
	IPXYN+96Kz2ccY0mGWrDp03dgooJ9a4ef0cUqCHHfJeBjErTaJUYwk2McbIOzkfXg28PpXe3Ftu
	6bHbgxd/CZZiFFXwwaQQ3NToxGZ52Vk4sRQXMVwLvuEDClKm71eaXSOBxsBzsQqy5XTk7c2Rwky
	r8QCthy86dpu8Lx2mbKpr3jBd1n162o2jv/l7z7TEVx7gYm3R5KfNFZtX55P+d4yaFs1TjERWkt
	83P/SY++cT0aIIuUdmWpjmiWFZQARbI/kfvvgljW24IYt6LgD98g7XZCVTrmE2TWaPwEhNU0XgH
	4O7G68JP55iHy9qm+TIyTlwSH7gWQVljBXMUVGz3TYqtgJni13OLlccFjaL7TbgTTIb7zTfl80N
	cc
X-Received: by 2002:a17:90b:3cc4:b0:3ab:afca:1d79 with SMTP id 98e67ed59e1d1-3bbbb43f71bmr2002851a91.21.1797945934356;
        Tue, 22 Dec 2026 05:25:34 -0800 (PST)
Received: from arch.localdomain (ec2-18-166-215-70.ap-east-1.compute.amazonaws.com. [18.166.215.70])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm9091501a91.3.2026.12.22.05.25.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:25:33 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 0/2] dt-bindings: leds: issi,is31fl32xx: Convert to DT schema and document missing features
Date: Tue, 22 Dec 2026 21:25:04 +0800
Message-ID: <20261222132506.337248-1-jerrysteve1101@gmail.com>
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
Content-Transfer-Encoding: 8bit

This series updates the IS31FL32xx/SN32xx LED controller binding:

- Convert the text binding to DT schema, use the common LED schema, add
  per-chip LED channel limits, update the product datasheet links, and
  update the example.
- Add the missing IS31FL3236A compatible and datasheet link, and document
  the optional issi,22khz-pwm property supported only by the
  IS31FL3236A; the driver already supports the chip and the property
  (commit 758e743362cd).

This series is a reorganization of the earlier series [1], split out to
include only the DT binding changes for easier review and merging.

[1] https://lore.kernel.org/linux-leds/20260607152002.446617-1-jerrysteve1101@gmail.com/

Changes in v2:
- Shorten the YAML conversion patch subject to avoid repeating
  "binding".
- Add Reviewed-by from Krzysztof Kozlowski to the IS31FL3236A binding
  patch.
Link to v1: https://lore.kernel.org/linux-leds/20261219095622.112833-1-jerrysteve1101@gmail.com

No driver changes are included.

Jun Yan (2):
  dt-bindings: leds: issi,is31fl32xx: convert to DT schema
  dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a

 .../bindings/leds/issi,is31fl32xx.yaml        | 186 ++++++++++++++++++
 .../bindings/leds/leds-is31fl32xx.txt         |  54 -----
 2 files changed, 186 insertions(+), 54 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
 delete mode 100644 Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt

-- 
2.56.1

