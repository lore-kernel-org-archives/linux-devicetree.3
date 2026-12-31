Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732990;
	b=n5+I3jvOc5aEVdfzI2sswcPyhfvpd6lN5K6VJG616YF0Ym36OzljzfgYLXByD43BAh7j
	 l/DNT4teNbzEaJO6v0l5rhHBAp3YLfu1AxS8fvRdtZLUjhC1/IjITU82vTZK2hbUqJ3Zy
	 HB4/bVz6gFQ32lsYljdNJgjPt6wyOymEOpOFPJP/+Hoge/pSCZdlnHdqJ2L77OfFrizdm
	 AwQrxGW1BIUCjpgek+AzQGQhh/ln29gj3YorsEXRcG9fRpIISb0LEujU1FLsxE4bS6FXY
	 1JP1RQZ5J5XGDVGaGCsPkwnX41G5Wdqy+oBA5aMThQrildnTA42xk8gkof5wMdChlTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732990;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2TRGGqdAg2RIoRpbQ2tX64iOA6VYstR62jIXOnk1NJw=;
	b=R2YNPQW5eLxxfOKmFDxtNIA8Jga88AzB8D8J9svlQmnEBaNBRpwwi1j0pB51LqbOeLDk
	 XNPt8S9tZcK7jtQ97YU1NV1zPCVxp/StmRaPV8Yp5AHJ6X2ygK9RS18zzJEJpN4NOC4Nw
	 TC+3NB+N72XSBfl8o56TfkITtGup6F3PS02L/j1SSN2iFcfYuY3bPAajMKjHXODpq2ZEb
	 A3l/vTd/qQ1ylAcUMZ57Cm+AzJoHq+j6jNrX2tE1mSKtmghpuPrPEpq7n6I5TVOadrSXV
	 beWoBAHhtG1G8fkjUFkEkrsFvdIu0H8CRfwR6MGtJRwI7f6Xo8XU80OMXvtA5oBMrjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="VZjIx/k0";
	arc=none smtp.remote-ip=91.218.175.44
Received: from out-44.mta0.migadu.com (out-44.mta0.migadu.com [91.218.175.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40784606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 16:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40784606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VZjIx/k0
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2TRGGqdAg2RIoRpbQ2tX64iOA6VYstR62jIXOnk1NJw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798732987; v=1; x=1799337787;
 b=VZjIx/k0XK8AR9F71in1o2f89kaqnhshY/E/8JQb4f/hKw8fHyDrHUmLFaoi8NdqtqgjC8hx
 gEtPiMWEEdNw5OuzVfXVFCIGbvN56oh2fP9mZrBENRNuueeSZMuVNAIDVFJe0cxO8y8YCZNciUa
 qIXLRrTleUvCOP73voBrAKN0=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2910d13c2dd730c0;
	Thu, 31 Dec 2026 16:03:07 +0000
X-Mizu-Trace-ID: 2910d13c2dd730c0
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	brgl@kernel.org,
	krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: power: Describe the Exynos modem PMU
Date: Thu, 31 Dec 2026 17:03:04 +0100
Message-ID: <20261231160304.127365-1-luka.gejak@linux.dev>
In-Reply-To: <sashiko-outbox-293497@kernel.org>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com> <20261231021553.365721-3-trijalsaha2012@gmail.com> <sashiko-outbox-293497@kernel.org>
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

On December 31, 2026 2:31:29 AM GMT+00:00, <sashiko-bot@kernel.org> wrote:

[ ... ]

> Should pmic-reset-gpios use GPIO_ACTIVE_LOW in the example and define
> logical assert/deassert semantics in its description?

Yes, I think we should describe PM_WRST_N the same way as the other
two resets. I'd keep the detail about the warm reset though, since
we assert PM_WRST_N before releasing CP_WRST_N and leave it asserted
until the next power cycle.

The example and the driver agree on the levels at the pin today, so
changing just the flag would invert them. To keep the same sequence
with GPIO_ACTIVE_LOW we need to request the GPIO with GPIOD_OUT_HIGH
at probe and invert the four values we write to it. We'd also need
to update the board files to match.

Best regards,
Luka Gejak
