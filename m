Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654969;
	b=PrT7Y0/KoK3bJgv9zyhvFH62pG4Ju7/xZBUM8JLP7uU115l6ED2Jl0HqmSNA9UMm7RxJ
	 es5YeJ2MsiuhFBon7FJRZaTZFzo8TPa5CFxplk/7Qqn+VRvHjuGCZEZFbU5zyMg9uvqJu
	 0Ur/l8sWm/IXEOYfZ5A9ZmSHdfDnj4fwy7vW0Nex3++Q9JgS34+YHviqwu4ncjOcuRoMy
	 OipTRRU2xF5Ur2LMpiCWHJb4vKJTMAe6EaLrX1PQmD3dn0ouH6nk+mG8K8yJVTzxEiCuG
	 ucaSdNt+QvmeWiXaEcmIqHY4Ch/5LzxMaa6IqloaX/4mS0NwYYxT1+fA7fO9BTlgjeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654969;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WHFlq4e/CB2yayLX7C/wHrhizBMT8s4vWEODQtEwXEs=;
	b=MpZ1i2KYp8BQfRRlaiHHcktnqLdbUiSKoolzxUaEiKV3skQtlCIA1FWwMIIG61zidBh/
	 jOTziU3TFxWTtzXOdOHTBkLHH0B4WQEOkwJ6mxrYiJDr6RUAKhHNmjmsa3GjK0R87/o/B
	 dpC1sArHHCx+2PWdC2J3/txM2zjCURAcSPCRrQFuO4VxPKikq//u/RvD3KUneAY3QwBbj
	 VrTTIGlfTTkpm5WPB9572CLTzUFiWXHLrftfcQxos9XXsPkcmJJNxIWEWPtCZ9MhhZTen
	 rhpJ6RIjh2VnTBqoim4DPbm4Wu2+KjrqOSstChIBWXdz9HiZJxPCoODabIFep4/GRUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lvkasz.us;
	spf=pass smtp.mailfrom=lvkasz.us;
	dkim=pass header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=hMPXbINY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Fba6Wn8w;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9390E606A337
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9390E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=hMPXbINY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Fba6Wn8w
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailflow.stl.internal (Postfix) with ESMTP id 13AF31300638
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:36:08 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Fri, 18 Dec 2026 23:36:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797654966;
	 x=1797658566; bh=WHFlq4e/CB2yayLX7C/wHrhizBMT8s4vWEODQtEwXEs=; b=
	hMPXbINYzwKIUgHyherkJGqqRx0hEkwwQ7iCseClxOrdssmNrQ+toH1jG3E93I76
	aQLBsid39eBDvcdD+5PnA/7KDuADckHbc5JtSJqRg+ZASjRSYFvrmiY66cDnJkBc
	zTLwAoQV42jtLJ7yDB/dZNcxbcTdGClC+UoVlMw3Sj2qH8EXXu1hDpJN9k1PSfzk
	gxOSX0CfFUwYJHQtyPVI3dkFpjVSjQx7NJlU6VNGdg5kWq8ThRMan8E9sKpxXvXg
	qZq1E/Oi7A7fAOVvI8RRqCkmo4YWjXEskL+X1M/0AJFqX60QcSlNm5RDjhL51waQ
	0UlpXypJmPTVKURmTVchjQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797654966; x=
	1797658566; bh=WHFlq4e/CB2yayLX7C/wHrhizBMT8s4vWEODQtEwXEs=; b=F
	ba6Wn8wx2CcyFw1yB+4zDTx4qxnCmx8nLIY2P8lgfZh6w4FAhOf5ylx8UaH+I8YS
	3czP1uaDzJF0w14Wz+fXj4/QROFk3FTYOhPyzrin3e/wCb0/HIWDw+qMxdlWNieb
	tyRfVmyHwJijRtfyf+7jVLQHBg7W8EHk7ZH2xVFqbiLqVCP/ZJXZB8fNmk/W/u/s
	xHQcTIIldqC2PsFEJNbYmIcQPtAoHCOu0PYbRsXqK+mqR4J/c18R0FSBC35xVlbQ
	zKBjmIiBx1IbWuMxpK/8jrOWwYIKe+HekOa0P9Bd+j6+OMKZAi5RTwHWDp5A9qm8
	+aym1VPB1PhWLVAaF3z7A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797654966; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Rqth0aeQmPPDAAUEK6s2xo3ntlFT95ALRUH4DQlSsGOriru
	oLjfZjuzlvAyPm6kvm0EAOckmn34aw48d8/KHI7oFbm+fWNrsqU+ghPg+vEMgmNb
	pcAOKTf80IJzSHjF1Wz9hn9G6JDHdEKT11ZD2/SnumzuKNxZuSpZpud0QTezVTFC
	631k/uTq/lf3XbPJ4lEfoqrn00U+2PkSlWq6QXIjCtfywqWkWT9QKFpNo+2Hjp07
	w2DayCBmXLIL04Arahtnbgc7aApGIgmo3SGwu5otAMKt5qs+C0/SQ3rWccchslfv
	LS3Tng8u+UEvAD7ISQEZVmLrc+6BVt+U0hVWHfw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fmf+6NTzwdBccFVDiL1s/kF1ECraBcFSb+CSQhyPgpo=:n9qjQmzkeahYx7Di1LzFTKl7yq5jnT/UZu/KpWMM4KQ=;
X-ME-Sender: <xms:tQkma30PgHWgnsy9i1VV6Tqt6sn0mBRrxOU9HE-RXzL8LM-tciPL4Q>
    <xme:tQkma2N3aAWody34NwwbvXj3PIe4tkq547BxwypELU6pFbB6jrAIMUPGO47--27MA
    ZQLO92hhWJ4qR1sgH8-W_OhkLx_e-zzsOHj0QQnntGl8gPE3WDv0qo>
X-ME-Received: <xmr:tQkma_XbNpmoYS0eV6qT1gz12W9kjxdpQCJBwBhAoA0KwvRxQGNIOwm4TSmsnVnh2Zi_SylMPNrJy1EpUflbgcSyf2lmlX8I>
X-ME-Proxy-Cause: dmFkZTFPyiZGL1oS9VZ7O/tQLj8YL1P/4zifEdDipB5P38zpxRQplRw2H60PChXXm0Wka4
    MoW1NK3Ntb4kQZ2YpC4f4oompOpvGWmTCYblaUbax/A4DTYLx9YgJCF6m/lgDnNDfZxxpW
    QAyQcS1/MP+NrhZRYYjGP4KrOJWdlPvgWpQ2zfkhpKwwBgny5AvbNJ94adWVDNulOrDjW3
    8cSXzVaxBSS+g+ZjyYC0qlru8J25VcODbmOSBfy8NZac9K2FGIHwLvJJG99Nxb6TwOPnLS
    xVQwrFZjJIQFO7/k9V6FVlKzDKAyePNZ9MKqZJRnoQx0FFGd+hQXB+IBIWnt2tBPCmxYJg
    sJpI+HtcU1aVWO1La9kpKdDsLzPnwdYBYKWI3yXJXKWZxv62li7wsgbv71HBtwo4CsxpgO
    3f/QjPQ3tmn5mYbvkOCyASgjp05P6ZuDe7+Tem/QcOc/Vv/Fg3onBP6S8FEU8j/+u6pURZ
    cEBQg2nRQmuSiGkQpGF7784Nn/VDsMiWuxU8tVjtAFpyx71OBj/me9mn6VpX8+mO60yFHy
    ZafsAzx2meX0lmArGHi+FsnkeDxGMDT45OHsu/4Xdeihfp0I3U/FpxGuWopcJOK1xqQWWQ
    7dnHzHjwoq2CHGPK4zM1HrXCvekkGFOnfWdqQlFlT7pXcy+JZc3kBD08N7qw
X-ME-Proxy: <xmx:tQkmazZlnG5H8Bt9RekGL0VCqNMcUwIGxPlFpO_IuzTTu-h_ihb3cQ>
    <xmx:tQkmax3AtNiAHf2F91rVbZxG-l55DT8MdsMFQ8DQF-2nglKteg_pDg>
    <xmx:tQkma3Dfdn4ubywugR6BwIHKsYLLg11iHYwu4OzhcvnDXkBTg5v4tw>
    <xmx:tQkma981RvSXThdBtYUUhvlK_73yz_XA5u3Alv4p2-xsdJPiHPq51Q>
    <xmx:tgkma9yTU6s_V2K1ru6GX_qxWIzI24IGuYgRneru_aKf7w4vcL4U6F-u>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 23:36:03 -0500 (EST)
From: =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Date: Sat, 19 Dec 2026 05:35:32 +0100
Subject: [PATCH v2 1/2] dt-bindings: arm: samsung: Add compatible for
 Samsung Galaxy A6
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-a6lte-dts-v2-1-04e02f8673b3@lvkasz.us>
References: <20261219-a6lte-dts-v2-0-04e02f8673b3@lvkasz.us>
In-Reply-To: <20261219-a6lte-dts-v2-0-04e02f8673b3@lvkasz.us>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797654956; l=1055;
 i=kernel@lvkasz.us; s=20260902; h=from:subject:message-id;
 bh=n9qjQmzkeahYx7Di1LzFTKl7yq5jnT/UZu/KpWMM4KQ=;
 b=1Msj6v5ghUTXd7ewT+muxOIGQ6etP7IiYH7+jO9NtRof+1qS8+CABIT5jhWndp8fVaeydNByw
 ZY1dBFk5++HCGTohRMa3zde1IF74eFdskGD2PCqxe140pDqN8tz2VsI
X-Developer-Key: i=kernel@lvkasz.us; a=ed25519;
 pk=QC8jK7n/1I5DKDJZLvjBgYuzA6b9N27+TADQB8+iFFA=

Add binding for the Samsung Galaxy A6 board, which is based on the
Samsung Exynos7870 SoC.

Signed-off-by: Łukasz Lebiedziński <kernel@lvkasz.us>
---
 Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
index db19a686f490..cec54f533d21 100644
--- a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
+++ b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
@@ -217,6 +217,7 @@ properties:
         items:
           - enum:
               - samsung,a2corelte               # Samsung Galaxy A2 Core
+              - samsung,a6lte                   # Samsung Galaxy A6
               - samsung,j5y17lte                # Samsung Galaxy J5 (2017)
               - samsung,j6lte                   # Samsung Galaxy J6
               - samsung,j7xelte                 # Samsung Galaxy J7 (2016)

-- 
2.56.1

