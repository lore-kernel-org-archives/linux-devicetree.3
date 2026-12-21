Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847666;
	b=QRI02X+Lf/IUCrSrI1RIymSTCPOEV941SwEs5arVo6aJ/G08Wz+e3Tt5aPxpmskw5tTe
	 inCuwfv2GbjM9NM9UqofsQwe8S7ZyFNUOm1ywUXEKDZRnkeaPApKdaxPIJDWecDBhLQMp
	 e7UoIrnGtikF2zSlfitfaWhoiYZU2qcFuBF1ku9/ObqNUt3bWri1nBpw9u6m9y1LeCju8
	 mWK+3peRGZB9nAvjOizStW0Oa+NRwzuNce3E+UtR4jSewcVvQczwaiHTvzTMLa5KS94AS
	 Fztjk7ilAGBNm4bF2OZtOdiA5lbmUJ8B9XwSUZiWA4p54zz0xi43wpMjn9vq3NQK3qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847666;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DieFUfhF9Qic2+6meKQghRXrGLsu22r0vWkbp4avZb8=;
	b=TTKpG7/iwwj3nWF0KbUU2qZRGGOlXI+bmC7JHWvK9doEWxG6Q5pLWRCHN1V73dBsiA3O
	 Sqdp7cCccVO5IPTHWSahGqGgExjHqomgDwFLsTePKjRd5VnCe9ZrlqzLlDnuwAAbFR4Ka
	 /FH0KH9RUqJN0V2bhgQ2wf4ZQwryVVSG1Z+IBmbyx7yE9GlpWS3JbrC6w0RmoNYXcDd/J
	 owetVfNQL/SgxxA+DVejoiaGbvtXXfz6WcRm26RlEH6Y6VVpzRzvyWeXTHWs1ROpkFEeG
	 ijisBoNYpQkhjwMiogS12PQVedZvFqJfK2F6t2SmiC8cj9t8+0mGh/BvNRqtQNOCLIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6OGR4DZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3275606A31A;
	Mon, 21 Dec 2026 10:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6OGR4DZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B258A1F000DD;
	Mon, 21 Dec 2026 10:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847666;
	bh=DieFUfhF9Qic2+6meKQghRXrGLsu22r0vWkbp4avZb8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d6OGR4DZxZNuPCn7Y7hJUNihW/FXIoLLYrJ4oYF2D64U1uAVf5jrm8zorLDdD/6sE
	 exFCMwlFh7r3/Lz3gV0In3p9EHyRwtqBUADv5wrD2hW9JroL4L7cpZ2inKAZLBI+eZ
	 PjicD8SAmI0hfWyMr5Krbnzsp9h0WjC7rypvSDrRE3ThW6onHplQcnejdqfTUf4v+Z
	 eo5aIu3veVpx955BKsUR7vVKjpZze3eTjUdZv9W5r9Jp3tMdm+AUqz57QYVEFUs7/B
	 rIPtQ+ucvRSNPNfQ1loaaua3vygqB5IjHrm9NsdNjnXpScKWlQbcgeJpddIZGC+rzo
	 jrcwDd6rPmktQ==
Date: Mon, 21 Dec 2026 11:07:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Pengji Li <wjjsn@qq.com>
Cc: linux-wireless@vger.kernel.org, pkshih@realtek.com, 
	johannes@sipsolutions.net, devicetree@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org
Subject: Re: [PATCH wireless-next v2 0/3] wifi: rtw89: Support external
 calibration and board frequency limits
Message-ID: <20261221-quick-sassy-chimpanzee-442b62@quoll>
References: <tencent_A65A405ED59C59E58BA9D4BAE98857D3B407@qq.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_A65A405ED59C59E58BA9D4BAE98857D3B407@qq.com>

On Sun, Dec 20, 2026 at 06:17:29PM +0800, Pengji Li wrote:
> Hi,
> 
> The TCL T20 Pro has two PCIe radios marked RTL8832AR and RTL8192XAR.
> Both enumerate as 10ec:8852, but the first is wired only for 5 GHz
> and the second only for 2.4 GHz. Their calibration data is stored in
> a factory volume rather than in the radios' eFuses.
> 
> This series documents the PCIe binding, lets rtw89 load an optional
> eFuse map by PCI address and uses ieee80211-freq-limit to describe
> the wired RF paths. Userspace extracts the two maps before probe.
> 
> Changes since v1:
> - Patches 1 and 2 are unchanged.
> - Reworked patch 3 in response to Sashiko's review. Build the channel
>   tables before selecting the default channel, keep the driver bitmap
>   in sync and check channel corrections during scan against the wiphy.
> - Filter out unsupported UNII-4 channels and channels outside the DT
>   ranges before checking for empty bands. Removing these channels from
>   the tables prevents regulatory updates from restoring them.
> - Reject an empty channel set before registration. Select an enabled
>   channel both at initialization and on recovery.
> 
> Testing:
> - Built rtw89 on x86-64 with W=1, CONFIG_OF=y and CONFIG_RTW89_8852AE=y.
>   The unchanged binding and example passed dt_binding_check.
> - Tested an OpenWrt backport (backports 7.2 on Linux 6.18.68) on a
>   TCL T20 Pro. Both PCI-addressed maps matched the factory data and
>   both PHY MAC addresses matched their maps. Each radio advertised
>   only its wired band and passive scans found BSSes on both bands.
> - With a test DT limiting the first radio to 5500-5825 MHz, it exposed
>   15 channels from 5520 to 5805 MHz. The list stayed the same across
>   a regulatory domain change from CN to AU. With only unsupported
>   UNII-4 channels allowed on the second radio, its probe returned
>   -EINVAL without a kernel warning.
> 
> v1: https://lore.kernel.org/linux-wireless/tencent_2A3B66752E70535FA76D5E25D2FE00B55509@qq.com/

There is nothing except cover letter here.

How b4 diff is supposed to work?

Best regards,
Krzysztof

