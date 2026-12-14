Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236757;
	b=pweg2krEhh2U5ApzAqcNEhsReLKpRVBE2KZMkYTmlQnhh48aQePiti6BQLQrjIzXpOzH
	 ujSh7luRJosPBvUxz6HZyS65I09XCFsgWnq+Lh4H35dGttk/W2h+j7dQxOQ6oWKL3SiqT
	 JJ9vL7nUqvOpPLgIpMy5VBvHg66J+n0pfN6b9CTK8t76SGvNsk8EFLhTHAW0LjIhma72b
	 K+KIvMgZLDhTZtFtyB3YUFIOPKDE1QneFrLqTxANmDkOSdumf7bgmgcZVj3t9dkLrNc7k
	 WO3f75TSqOZesWGoerMKtMpnCa2VWPphaqqcxEfj5oY6Xteq0+jSIV1qNaSyQKyLbPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236757;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o5y5hqg7pNSrufRD5fIHp2fD4jkbJE6LdR+gx4eHuDU=;
	b=X1l6jFBzonIW3mUpBAnm+5HH18K/mlYX8xXLiyLCdEukJSddFBUZU955pNbOVHizRpcB
	 9VDeS+E0TxqNX9SeoRsulkDZNBxbFBPVJJQnOIWuPZyvaaqBkgnvrMzn2yavbLHcxng6l
	 CJBiRT7OSuVcJrLeHDSvnpzynb+dJzrT3hxy3nGfZ3Vlk3kp8FPre1zurQdAkKFHl1czP
	 j4NgHPGEEvHXcBVyEdZwaOdfVYT4shm0GergbOQ6T2s04N36ELGx+a6tjglQlH4FY5vhx
	 U2jbD3I/rIGIR4gNtavht2VB1JASJUY8KYPp7bpaXqx5EM03z9V6HqHPwOs6ghHXkfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OI4cuXuT;
	arc=none smtp.remote-ip=91.218.175.166
Received: from mta0.migadu.com (out-166.mta0.migadu.com [91.218.175.166])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE855606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE855606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OI4cuXuT
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zs/hOi5+35FqM805ImyJkvUS1aie7mXYa1nLWeYYuYg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797236755; v=1; x=1797841555;
 b=OI4cuXuTt94dN3CNnxDwqnCaxtEmdeUN/d9B1sByv+DzzGY6dexjdP3h6zBKw3yCpiM1vNKB
 Tz8mSfbq/fqjSTKomnGgh0DvQits2rtofEbRE9Eq2BNbo6k3grPeKmada/T6GCAGHetdniBwdIw
 4+7le5m0bw/HyApv7NGfgavM=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e6aa3025b8df07a6;
	Mon, 14 Dec 2026 08:25:44 +0000
X-Mizu-Trace-ID: e6aa3025b8df07a6
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 16:25:29 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH v2 1/4] dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
Message-ID: <20261214155105.0125@ccyhp.duckdns.org>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171445.85910-2-cheng-yang.chou@linux.dev>
 <1854e2a5-a2dd-4aca-ac2a-2859bf8077b3@gmx.net>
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
In-Reply-To: <1854e2a5-a2dd-4aca-ac2a-2859bf8077b3@gmx.net>

Hi Stefan,

On Sun, Dec 13, 2026 at 08:12:17PM +0100, Stefan Wahren wrote:
[...]
> +examples:
> > +  - |
> > +    #include <dt-bindings/interrupt-controller/irq.h>
> > +
> > +    adc@400c8000 {
> > +      compatible = "raspberrypi,rp1-adc";
> > +      reg = <0x400c8000 0x4000>;
> > +      interrupts = <52 IRQ_TYPE_LEVEL_HIGH>;
> > +      clocks = <&rp1_clocks 30>;
> Please use the RP1_CLK_ADC define

Ack, thanks.

-- 
Cheers,
Cheng-Yang
