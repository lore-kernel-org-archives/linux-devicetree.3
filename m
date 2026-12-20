Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781278;
	b=Os/O3okWjpRVUz1kieW+EmF9xcALyg4WBKY36y0AJl8DwHRBuT6H91wcdPPL6fGbCpGK
	 pGy1w6K7uRWM24jLnUuO7/G5hT1xsPFe6RxM551iP4COrx3H2Qd9/3lAP3nse54GqFzsx
	 qnSqJ1oQsjcxxcbieSk6H3b83pv5dRuARLkJzl1nylIYiE1PFjpRpVky4kYjt+ryoaaNJ
	 +WgB4LZiddFu2VoF1nBVn89Lt+clArBMZDwPn+YReDWGIBySBFA2YVlAHaDoYQWm2CpPs
	 D5zdjp8rz/I20BDmfavX41K8gYJd+1bAsXyPXvfovp864Mmcx+U8Vb3yjQlMXXRvfOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
	b=ufYIimnvdg4PmgOruzxNCtCDmId8zZPIyCxXQok+DbOACI59tXHjHOxg9W1V/M1cTZzV
	 oeguHjiIAVSt15pkXtMUwtYyNRPEAoLurcRhG7T7+hbLFxfQAQIKeQVIEXI7sTxZ4gZCs
	 WR6RJ1zqPOtBcAvOwqPmtXt5tkU7nYD16FyrwJWFPIHA/Db92tY0Nk4ENSZWYR+0MOGru
	 +442SYe73//GGwL0OpWBPCO6dskcqICo9BHXnOJrKNgvovU4yWmQwvaMoM7fnlf0jfTLi
	 +db2CZdRj5hevU3DS+CJo8oFKtASYezjgXtX2mP8GpOR6GTyD/X8SOkL+nYURH0tPVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DaTeQu+0;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420EC606A68B
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 420EC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DaTeQu+0
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aad6102a7so552409eec.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 07:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781277; x=1798386077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=DaTeQu+0Yegl2lvKMh+NXPW+GFbZrrkRL878vw2fZ0ZkxrG6xAgQOwtGxKnEkmiqFm
         kC/0SZxFKAmeTVWO4jWPrCw/TXitc46gyLwxDNgKwmjJRZIDVqEC3lrtbMJQfg9UJ//L
         hDaHIsJhaYFpZFHc0+TVpirwoyevDTdRAhOBQAG5MIwqhLIjGxWyhrExJJsViMlKbH3/
         Yn2OsJkfxxy+OiUXltKsreuE5L5Ar5chp7VPU+1h4euvkLAy5u9JLCdu53jvnVTNpi6w
         GSPTb6NRQkp1CVQwGROz72NW2fGrvGgojyZ7GyVf6GJMF801PRddcs5QjCstvb/pV9aF
         BT6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781277; x=1798386077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=dLWQqaJUoSKvmPVu3KXtCRZ+HJPei4H0IFY9PaPm4D/CTtYuhl5WzgpvfxWkOkH1GZ
         oL4rGIFnxi47DFr+8wdwtkgVLxtGjjjMKZAT4RCbrWrc0RG8BVAEz2Iwx75qGVSJBgfv
         ocW6EtvFeMVx8zurs1RkwJiRLVTYpoNUsHZobYT5M1UBQAxAZy77TGngTFcOuyhNKpKe
         Eix1WSGI/19zFrigwVVpRb6ooLei6oOTJ8VpRymmBuJYcPY4Jyy1grTbgRPDEPx+4T8T
         MX1Oar/ybXi0vzeZm2z3R+Qsa0stCVjudmJFX/zixGJeb+nCXmC0ej9n1wq8owI2Z0X8
         TtyA==
X-Forwarded-Encrypted: i=1; AL+hErFtO9k+I3YJR0jCSdWPX2GFpCA75Ktc6HFkWiIedsOEazzGmtQqz4dS+/YzLLAe9jvMM2G2dvQnpUtT@vger.kernel.org
X-Gm-Message-State: AB4q+uGyagfG4mLnRrMG2u3/GWRgIbIGfm0bahxtyh5WAyTPGPHdy3Ty
	6DkcjDo+a8sz4LgjeIcXYcyucgChyRkJvbCIVWdLfx5kLbOE3u/6Ddi2Ux+a5UBu
X-Gm-Gg: AZFdTZe7VOdiuC/J/x4WiY9AeMmGFIUXXD0XcYr/k7tZ7Vu8OBbQszteQHGubewzS57
	yTQifJdJiaSWgqwf0As9Ac8Udye4ZEdXgOO58LL6k3UAJEoH6maH/pFtp3e+ZX5C/S40E9a6Wnc
	XUkOen9dAkJAxtQhD4Dl/qRfTL3wTr4ajJq7V0gys7kNwsGJ0v5CJzzJ8N59uoxAQ6ZX+FKZPT/
	EJ3gzE3UHPAV+W7rmHD76kZtme8+DTMu5ORvKOaf1/fr4PA78R7vwC51pBhKu59NohFrv4kH7rS
	w8a+KURpsOlsoGOJMb82ZOVy/rd9EDVA+/iVOHJ3S0R2lax0wZbaK1VS3/+sR6BRCOV5MtithS0
	HpPQb1BSBtK4jfzfVVbsLnLCUgZY1YfgehGI24o68wwRnfsFtTM2TMu5Spsfivs7hjWgIl5Itn6
	bpYRG5DBXfbpzlobjx41PH7O3sw9nzZ8752BDBblCdzhtG9DyaziAYuyZQeC0xJuSSDZ38i9qA4
	XtEjZMP8/55nSkx0sCzMMHcAV3wWnZnX7IU1bpljS5iJuR+8zeoz4UW+BiBZv+Ilf2ilgzLntOx
	nPZX77duNla2pRpSQEORCFCHMLus1eMtXEQod6yqdRZov+ljLduMNwU0K3gM43+7iTDbSEJs6hF
	xdx3g1MlrcOX+4jmlcEAO
X-Received: by 2002:a05:7300:e402:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38a99bfcd23mr6685324eec.0.1797781277303;
        Sun, 20 Dec 2026 07:41:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:16 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v5 3/4] dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
Date: Sun, 20 Dec 2026 15:40:54 +0000
Message-ID: <20261220154055.2545623-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220154055.2545623-1-weihong.guan@gmail.com>
References: <20261220154055.2545623-1-weihong.guan@gmail.com>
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

From: Simon Glass <sjg@chromium.org>

Add the compatible for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2 and a 128MB SPI NAND.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
(no changes since v3)

Changes in v3:
- Place the entry with the other Luckfox boards, in alphabetical order

 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b16..2f7217051 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -852,6 +852,11 @@ properties:
           - const: luckfox,core3576
           - const: rockchip,rk3576
 
+      - description: Luckfox Pico Mini B
+        items:
+          - const: luckfox,pico-mini-b
+          - const: rockchip,rv1103
+
       - description: Lunzn FastRhino R66S / R68S
         items:
           - enum:
-- 
2.56.1

