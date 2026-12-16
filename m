Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415619;
	b=HBHN1Ji94q9SrHjSvApau7GZNgfqwbmHrXUeL/A7aIzhE3wFN86pwM80cf+zdwXEDXef
	 2NTlq/lkH9quUn1q3+M8skKEks+esndGwti3TKeyTiJ4kOBPraxvV5hqGqt6bAmj9R0/a
	 X8+qq7I3GMRasM99UVYE+a2Tc/xYlT1M6+nPfvJ3IXsHPWN+PJN+6a2FWFaMMyipKL7tc
	 g9/mHtxyYImlcafyBHHM0IktPkoipyzh65R4nlOkBWZMZQ4LyCLM5pnEDSgQbRMqsD4+L
	 dV3ucQcDwrTOmUlwItOxgnk9vRWPODUEAlFlV3fibHWAIW4gJKTRZ06MQsF3gSopD9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415619;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=UmvTm9VS4IQeWpDaz+HrFE3WLeFWKK9DN4ZiSU5gPv8=;
	b=sf04ItpfuqhEATuHssL3xKQVD5PrkSArZymX5LQeMVZCVa5LH4J0eRuvo12zpoteQc1p
	 SxDIS0/8+NsDbKWCoHPU0tc+doVQlvgl13QIrRHnjpZRfMBmUh0UaT/LpaEZTyc51v8F8
	 3dOfJLK5n4nXqt4VXt2gY53H+1AgzT8J+pwnrXvmwR1QnbBb6SlvJZ4pIQuhcqnN3fuyE
	 vdsX92A5J16gqJZvek5C05uYsf27Gq9OZsHfGz78uLCCcbg0nlG5UF+u2tYNUCSSCj1gx
	 YBfPBF5ak2knMhYLUJ5mdBo/Rxd1870SZpLn+gJ1UvTVhZWjTh4ZJMp+qmgyGDYH7Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U+QRqzA6;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12C6606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12C6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U+QRqzA6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 608344E419E2
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:06:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 37F5960887;
	Wed, 16 Dec 2026 10:06:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EA273103C10BB;
	Wed, 16 Dec 2026 11:06:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415616; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=UmvTm9VS4IQeWpDaz+HrFE3WLeFWKK9DN4ZiSU5gPv8=;
	b=U+QRqzA6C0vUAo1gD0OopbEqCpO0GvNzxLbssuCn5rpTXz814kr69tqb5o6onTm3iH7XXl
	hQ+HMA58qUREEOMpw/sPRC2Kf0eNk4zyE0lwa2tQbI+Yj/7aZShdBW07FPU2XRtBOjCQaj
	rhk3j6YNpr4+uBUdpe+eUFXKYoRcyE4ZyLHNZYCuIp/JYmDpFE3fwwY8Gzge+sAMZCTocC
	VUc33G/XIm1FicPyeTxOxMp8lfAMjNswTng4qxordr+pckntFz7hadM4JXVOWfaagBgYH4
	UwDHhArO1ySDfb1JBZngXDaR1I8pbxCo4ocqBRlGOvyXPhOUlDNuung0djaR7w==
Message-ID: <741e0451-f911-4640-97a7-ed120c8575aa@bootlin.com>
Date: Wed, 16 Dec 2026 11:06:54 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net-next v3 02/10] net: pse-pd: Add a voltage check to
 avoid integer overflow
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
 <20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
 <sashiko-outbox-272670@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-272670@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/16/26 10:50, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: pse-pd: unratelimited dev_err() in
>    pse_pi_get_current_limit()
> - [Low] net: pse-pd: commit message misnames functions with uA overflow
> --
>
> [Severity: Medium]
> Can this unratelimited dev_err() let an unprivileged user flood the
> kernel log?
> 
> Because pse_pi_ops sets .get_current_limit, the regulator core exposes
> the world-readable /sys/class/regulator/regulator.N/microamps attribute
> (microamps_show() -> _regulator_get_current_limit() ->
> pse_pi_get_current_limit()).
> 
> Reading it in a loop while the measured voltage is below MIN_PI_UV (for
> example with an unpowered PoE rail) continuously logs errors.  Using
> dev_err_ratelimited() or dev_dbg() would prevent this.

This sysfs is never used, and might disappear in the future.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

