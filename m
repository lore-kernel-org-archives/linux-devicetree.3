Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975001;
	b=tHo20xcoIcBsdvHDfzGtXjbjBhqCVltbegzKjhB1KpBpkmHYDjXbm/SoxulZQV/ByWAt
	 /IlYrPtiM+qJZHJcEVEX7OKDbUoQDbZjoufKW3zAwNG3Cb8DNao/MhJAUJDnHxncXZv7P
	 1nLw5XjNfQgVlrYk8EE/m7yxwqr6ApfElNNkanUGgRZwzsq0vK84GtcvjiJi4gSj3O59b
	 Ybf6fXfNr1OGgM/PaXFVeKb1jPiS3YFRRUbvGzHE4rmGMnjhiHtHOwrtc1F9cUkweSFI4
	 1wQPArDAtX0VAOY7ffSXvIH2CEcfxrzCdCT+U5+RXE5aAqKBRQyPk/lqJ9SQi9RJR7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ygKwa3gnoPH7C8sKn7n3J7rTlaNqGDIXBmLpBMsLvzg=;
	b=4S4+s3rttkk2fsCHN2Yipvf4dJpMcYM/8lGwNRiqpdyNq4ymWVfKt/bqOw77s8bnS+qk
	 /yMcYm5H9lZoO3dXzTD2aXf+FYVEjA+gx+HKSOHCA6Uj2Lh1yqRM2OU/dTfTa9L+x6lHl
	 TgFnlNz4K40SySMAXwHk6mAKNi44m8orvLwmmwA4GTNERSGEz8NfA+Ual2V5M0nHny6KS
	 6UcJ0OBvJyN62rDM5Bo+edoTeikMFI7wayXU4ny9q7RwUKns7yNAs2BPP0KaIJi7d0kSR
	 YH1GaKUx2bBqKWy6orz05inIhvRjP/H746fwM0Sely17KX+xJUdxv6Ju6ekV7R0J7qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=smkDxx+z;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF5D606A68A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF5D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=smkDxx+z
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so1394864a12.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797974999; x=1798579799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygKwa3gnoPH7C8sKn7n3J7rTlaNqGDIXBmLpBMsLvzg=;
        b=smkDxx+zEPsm5ReJYC+rT4IeQmFISxAeMO7/5Q3CZXUkwt3E336mx/V1iO52oLLQpy
         u2SORMO0WBbbTdOsMf7YSA/JJQI31/1YgykdJkV9pLHLC1pgcjKDL13SDa2WggUBN8KG
         M11RPZMXbRHUq5K0RPeynpbKkc3AWAZN9U6geTXpfFqEfL369Uqy3wduOUHWYaakkiBH
         90DxpbQ1qRhs8h+0RfuWpa9LPS5GnhqF6O/hCFLKHdevO6v/OmW45484HDXQqLXlcYVi
         wP/wvbAHHqG5+1QvUfQDPtMnTcYG/2Wswz9iYBjVGFHpflh7GkcSWlOtOuaXamOz+QT0
         6Bew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974999; x=1798579799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ygKwa3gnoPH7C8sKn7n3J7rTlaNqGDIXBmLpBMsLvzg=;
        b=Kdj1HoNejO0MGYjgf5sCzMblYfMDKxfAG6NVLEQFMXvxHbETtmNef8/t186yx9XvT/
         IgdIZTixDtOjxhVj+I3exiwsjeFOo+5kCiRc0rn+kpSnXX8DnnKuUXHVx3CjQxY12pzy
         rxyKmlTVnxqnXrEK7qU+ntswSPuC2wHVsjBtfR2nLwy1r9nklx+I+hbO4UC/nYKNRbzp
         Su1T9QrzdLqP4/MUIe3Drhq6faDAZNBc5A2YEiHcbSlXqU9O+7QcHGJVTQXtrAe7pzTe
         /cgqMiTWi2k70p3rmIztxLhaPcwv5YXgcvZgFj9ppH2USprS+OtGMizb68RS5A0LUQwr
         qcOQ==
X-Forwarded-Encrypted: i=1; AL+hErH7WIl2sGB7JezDJgsB9PIuUrI15PsvAdaejUftskGGtc6wj7uItmzaHvPabTLui1I43d3F92noPyvK@vger.kernel.org
X-Gm-Message-State: AB4q+uHvVciRWj1qgLqKXMa2fcuIc647XZ73cu7M89ZfzUKmOVHlUd8T
	umyVgQLu9HV/RkDVeRIpwUohG5b5NzieoISmHr7PS9aEj0ERJzVqOtP7Odlz8yXYew==
X-Gm-Gg: AZFdTZdXWWs1dcl5dKUlWGOolXnrLm4Wuea6vAaq1LVDFnYsWHUFH3GpovboURMhj1l
	MlnNYFty19C3CmcOd/IrMoCQH+z89LGUqSLGrS/AdTLKNokB9jNyU1wVAa629qSY0UYLbyXUbgc
	B49GnDsQjMCghfDdG+y0I2EL8+MLrd+GC/8/qMEv8Az4CSmAERgBEJh2+U56WewukPokU95nODO
	82+dzzGksAbJ4wU7ObCv9Xrv8Ae3F9bB+eWGk2Huxt+1skh8S+17+WNBJo+FNCldQho6J6DHBN3
	7r+PeEhf37Yf3M3NPxSaPhxhSrdndcbrQTmmeFxP63Q59SEXgmh/Q04HHwkCNffH9xJATGuGcud
	RcK0SkADHEZJa6r1ax5pRIMG0tX91FIuDrkNC08uZHksFn3cYwt/qp1yEg+2nW5aHEHbrdTRrX0
	3srtWYxEEjk1T5/4XBo57PNOOGwGLZM7NJnrf6Dhl6UJBdXjlZfKxHGZc6bi2mBQrgyGiRzovbs
	edFauXDLDVdtSa88TWY09cBDg2G9xzZYxLmcZvf5wsUUn7PWX0zCABXTlVdhrj410vLP2PG5VUx
	60M34UOLd8HjXQObAk9nXuo/nyacDF2KimMCgZNK8SyxjCM3hklotJMLuC2YSnoRTlLOmQLDYAF
	k/pRDVl0SUk8E9jN8cI3+mvhZgYEUAdhky1DtMG7Ob2hS/wKP8FG/7ajskoNxyj1vcv8L/v1GaS
	C0iuLottO7/OAfKJ76OT3dwTybnkFvfgB4oZXjm5afqGwGYdL8M4bOs+QDo/E41uATrekclJzZ8
	DRRUGNGbrhJd57ytcPxN18j6Hcl6g29vaIEaWDgptd+8vDNby4m3BGL5Mzy8puy9Clvpi2KtEK6
	xxVqo9tpWvYhXxV9UPAx3cJ0Q07eThVGHPZ/gu2x4H30QOSvBQWb
X-Received: by 2002:a05:6402:1e90:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6d2fcc616c2mr1938555a12.2.1797974999585;
        Tue, 22 Dec 2026 13:29:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm388995a12.8.2026.12.22.13.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:29:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 1/2] dt-bindings: net: wireless: ath11k: describe the nvmem cells
Date: Tue, 22 Dec 2026 22:29:53 +0100
Message-ID: <20261222212954.1594349-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222212954.1594349-1-julius@bairaktaris.de>
References: <20261222212954.1594349-1-julius@bairaktaris.de>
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

The calibration data of the AHB radios is in a flash partition on many
boards. Describe it as an nvmem cell named "calibration", the name that
qcom,ath10k.yaml uses for the same data.

ath11k already takes its MAC address from a "mac-address" cell through
device_get_mac_address(). List that one as well.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../bindings/net/wireless/qcom,ath11k.yaml         | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
index 929a3d60aaefe..35d4c0bc7f922 100644
--- a/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
@@ -73,6 +73,20 @@ properties:
 
   ieee80211-freq-limit: true
 
+  nvmem-cells:
+    minItems: 1
+    maxItems: 2
+    description:
+      References to nvmem cells for MAC address and/or calibration data.
+
+  nvmem-cell-names:
+    minItems: 1
+    maxItems: 2
+    items:
+      enum:
+        - mac-address
+        - calibration
+
   wifi-firmware:
     type: object
     description: |
-- 
2.53.0

