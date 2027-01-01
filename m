Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844642;
	b=e/BFVGv+VM44/HwzmoCerRF9TZd7oPYWLGKEanX7lkii+gOM+LAqhz32S9cPDla3KzuV
	 tN9gs+hK42p3CIHwBcukQabPZ/Rig7g22bw3J9ID2Np6mnvQHvyQxEUERU8/AYoOjo4kY
	 oKupXXjweTj9JmuIDO3VAeo3EaNtQy+in1+nJ/c4RQC92PnQ/CCxjuzAN2OdWfW6ZmGeu
	 oAbkzgkGypUlf3WLnz5+9U1BMs/aC9YD2OoCQRx9MjTvDTSZMdNpDo81+kAKnclIFWWc1
	 XeQGAfNbV+2oASIH3sXe/BRJhmklu9ZYswVfbRUa5Rn2cW9srAkztzLkQORFt8VjyUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844642;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=3LhqdNfTc/0HO5uELu6Em5/ey9IXACLGQxtfpPB7GVE=;
	b=L5M7TCS0Ld9ivlldQlJg913L5O8TnL6h3CSP/pcpgmGCUn0JNctDx60K9TO6QcymtI8y
	 j2apXfiosq0ET8LBb4wAz1GuF0b2ZR65qcG907DHBlbPd53PFd7PqVnwnaycNsXILive9
	 Wg/Xh68ZDNlrRngHLdKcVMdyVRxamKoM3BivbPKtW4DuPbFm3HY8vyPbWXxbSp9qBGz18
	 1Z6DTWk3vpZSzVTjQKnZ5pUvJYtH9I0RuYJcsssXwrWBhXBX82FIKTASoNeZt3zmvF4x1
	 CaooaLOrPz8/afzsBbgHqkVs6TEINB7/ai5LQYq1hQs1PLOS5aIjZWMqZfSww80QEfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BTKslDFH;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DE4606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 23:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19DE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BTKslDFH
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D25D2C6344B;
	Fri,  1 Jan 2027 23:03:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D17D6608D0;
	Fri,  1 Jan 2027 23:04:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E437911550075;
	Sat, 02 Jan 2027 00:03:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844640; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=3LhqdNfTc/0HO5uELu6Em5/ey9IXACLGQxtfpPB7GVE=;
	b=BTKslDFHICgC2U8SPaqjdV6ATK1v/DVs98CqgbDfYB3czH6jz+fztPXLkxRumRX6G8Mcmy
	i2fAriAHvvX9/kdTDTKsTsApNG3jdydHE3p/TjaTTNHguGJl+3fHRwgS2Vf6McyLxEo6lK
	KJKZloPpZWyZi48VsPMqZ02BgwIQD19RAaPUiJovgOeWVgGvDH4xYvhIaPIveqv1BUtHbc
	lAFjS7se6Hbmv69lAjeTjebjY5xQXPFMq1vl+k8EMN6z3SSFyFwhc8CCxC6vmv7bePipSt
	b1nzc0ZXC82Y0SiEdkziru8kP+tilt+x8aeE3dp3fxZBhy9xNKQMOLO+X/lx1g==
Date: Sat, 2 Jan 2027 00:03:58 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Herve Codina <herve.codina@bootlin.com>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH 0/3] rtc: pcf2127: Add support for output clock and
 disable the pcf2131 100th counter
Message-ID: <179884453886.3048436.4586793299014530937.b4-ty@b4>
References: <20261102130712.25104-1-herve.codina@bootlin.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261102130712.25104-1-herve.codina@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 02 Nov 2026 14:07:08 +0100, Herve Codina wrote:
> PCF2127, PCF2129, PCA2129 and PCF2131 provide a configurable output
> clock. The first two patches in this series add support for this output
> clock.
> 
> The third patch of the series disables the 100th counter available in
> the PCF2131. This counter is enabled by default in the hardware but
> 100th seconds are not used by the RTC subsystem. Fully disabling it
> allows to save energy when the RTC is powered by its battery without
> any functional changes.
> 
> [...]

Applied, thanks!

[1/3] dt-bindings: rtc: pcf2127: Add support for clkout clock
      https://git.kernel.org/abelloni/c/3756d886d78f
[2/3] rtc: pcf2127: Add support for the clkout clock
      https://git.kernel.org/abelloni/c/12f26327cc5c
[3/3] rtc: pcf2127: Disable the 100th counter for PCF2131
      https://git.kernel.org/abelloni/c/6f9876c99eab

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
