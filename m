Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798102061;
	b=EOeW7MhNWh6oc7uK/Hy+QRQSqIEQw6Sd01TGX7JYVJfufStdU7QVj83DRFRQ9gfm6gNz
	 LWjr5nTtg62Hdo/zx2TH6uFjnQpCwt8RyYXfczGuGMEodYKqkNON7LyVqpPI/N/8/24ml
	 pfauQbJTUqjrtZ72mR3IZ6h+jpWXciWJ2hi+w9VM7yPgWS+FZ/1d2ZdJgfNG1OTp1qvyE
	 9gFy7D+GhmxpuSUr17HBqXRWHLf3K8uNQxSuIwKQdlHBSD4KWwpyswYoAmH+rMbi6gWHc
	 KM5R0IeEgsvpEVGqXm6AfUZxBxQ+QipeSXhaGYIbB0wwZVMbazcz/t3lh7uGGT0BA+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102061;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WC0hm28BQ36GTO4zJxg7puAelcOfABXgTj7FehHmtAU=;
	b=zz/KkL/x1vcVjXH889zxQ6YBLv45iWHz9TrzN1i4cpz6hlN+GG7kn4OkiHl2zzZ1YeEL
	 qEtq+TxEiXq1xwqwdnNsSU10ANyt9ktMal5syEoBPV+AWkCD2YuiUlBaBNVlPvyOQhYcW
	 uUiMKECvqX+Rx6x1C8rnB3p2CLg+W5cO0gMk3NnYhcSU6hFlE0VBPS94Qye4ohNb7rIKA
	 4hK2aa1ppmCFqdNB8b61AMf7uxpKsCxd3i4fSloZu7b43UhmSb82+QRCStpo3u94KliMU
	 yzuYh7F0XJsQSk2c9nbzz9QbucIVw9NaHFMZ5sAh8iOBvcHhHLleqRoxY+G5bwtP98g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZkueAE2x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA36C606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZkueAE2x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798102061;
	b=K5cBFuWTBVZlKjVZdtTUOERvNBSmEd9b58lsAhQo3xVVyvkEDghALOVliUPrZuVov4fI
	 O2Vajyd+fK4UTWGGthY402CRZfc/oGxxN1AIoM0PVcMqn2Jb38evBrh/KMUXF3l6X6Vp1
	 1JFZ5aQpo/IkZwadslZIOPek6eh66RFAMifOLywaGuKFLXX8mSAbcUcjM2RCueMkA2E5v
	 gSoiTJntRgpVaVJB02pF9ByflHtz1nUHgq48HQ11mfTskyZLQuU9IvmOx+sXCum0Mr6K4
	 RZ8Atikz76kV5WxAjdD8Atq1w5br+39GxiAiDHuLy+vdPpAhHLUGvu0olTTz4fmYcGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102061;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WC0hm28BQ36GTO4zJxg7puAelcOfABXgTj7FehHmtAU=;
	b=Di2OC8lG6sWacs/qhnlWD+GjkoIjmxnZmNVZKd7HWFcTTUeMjT6pCh2vsxprmDh3unAt
	 olHsEiIPWm9xIpSkQq0N7zxyVZ5anMc/6hXt5EBkEE7XvboXPP2QKdt4J7jmB7LMdD8CB
	 6munsUyiIxpKZzruvQIymwStBiB8ifEv9UsxcDge3ANmSuYL2QUh6BuyAWuDSQurmNokl
	 0ASRoyLguTmX7VMiTgyLyWkb2SMcVqwrMjepQYAq8sq++cVmEkbYd1I5tJhJpEMPPKJ/7
	 cbcPNMxhrqQd0WRb2IMPUVA9LUHV3u4DZHPehuwL1rnRZj7Xkwy20TGKGAdXq72rRpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CA9991F000D9;
	Thu, 24 Dec 2026 08:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798102061;
	bh=WC0hm28BQ36GTO4zJxg7puAelcOfABXgTj7FehHmtAU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZkueAE2xvRF1exDLHLcqg4qxjTnW6wZIdhlGILGiO7qHn3x+/wU6C9NeAQcHxklxW
	 b5g9IRyuP4IsUdNvZWLt2ADd4Sv1A0iyOhynPLQzyt/Pv2cMo1wa/9DacHfvFKmwvF
	 yqJ8h+fqnSPx4pKdmqRS2XawErbZSI0XUMHKwz1prwYYK9lLgyS12vbS2OeSb3b/6c
	 uIq9Bqu8XEv5/3FWNKAatRxU1aM7MVIDWNRzTcu4ek5sWFRaU/JzL/D4mnw0EaIWTJ
	 m9MtMnwZz8fhKQ3d41Q5HLHW/S7miALC7OEg74OdoH8z+i8AJ5HvuERfLm5UL3Jz+v
	 wbgc9Zlnhc12A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2645B5743D;
	Thu, 24 Dec 2026 08:47:40 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Subject: [PATCH 0/5] drm/panel: himax-hx83112a: Add Retroid Pocket Duo Lite
 Top Panel
Date: Thu, 24 Dec 2026 02:47:17 -0600
Message-Id: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqEIBAG4KsM/3MDKRjlVZZ9EJ2tgVDRioXo7
 gv7HeC70aWpdHi60eTSriXDkxkIcQt5FdYET7CjnYw1C6ez7HoIH6VyDVl2Dm6KMbjRpdlgINQ
 mH/3+z9f7eX7URPlRYwAAAA==
X-Change-ID: 20261219-duolite-top-panel-a56cca505d81
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102059; l=1246;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=pXR1GzjbIUcNgMBTSY2GozZ8i8TRFRaZeJPC3cCNmlk=;
 b=YJRyHzGqDsbj/BOsOyHbMnbyGngeo8Pt26WRgVroVpG7A5UZopGpmfzHOKg4emV53ATM5Hpxb
 O32/YXXv0BVA3Nf8chTx7qfyem8EUsTGejFJXFcK1kSG3G4PtHebPb4
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Reply-To: webgeek1234@gmail.com

This series adds support for the panel used in the top of the Retroid
Pocket Duo Lite and Duo Lite Plus. The biggest change here is that this
device requires the panel regulators to be powered up in sequence
instead of all at once. So this adds support for per panel power
sequencing.

The patch adding the init sequence for the new panel has three unknown
vendor commands: 0xb6, 0xc9, and 0xcf. I do not have access to the data
sheet to see what these are, thus I have not added them to the define
list.

---
Aaron Kling (5):
      dt-bindings: display: himax,hx83112a: Add Retroid Pocket Duo Lite top panel
      drm/panel: himax-hx83112a: Add panel orientation support
      drm/panel: himax-hx83112a: Modularize panel config
      drm/panel: himax-hx83112a: Support power sequencing
      drm/panel: himax-hx83112a: Add Retroid Pocket Duo Lite Top Panel

 .../bindings/display/panel/himax,hx83112a.yaml     |  11 +-
 drivers/gpu/drm/panel/panel-himax-hx83112a.c       | 275 +++++++++++++++++++--
 2 files changed, 266 insertions(+), 20 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261219-duolite-top-panel-a56cca505d81

Best regards,
-- 
Aaron Kling <webgeek1234@gmail.com>


