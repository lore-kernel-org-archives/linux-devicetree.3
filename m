Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890645;
	b=iQeNTDTXMldQ8FU+mmkT88p34R5+/KCq3wo8WTC7GjcfR3V7RH/Hnq4gUeLN4v7SJEOd
	 xJd8QXHYtdt2c1NkBGRHAqBCgsvJBKncq7s1ow5JbdWQKSg+TIbs9WRkl2XZhkOSs34Gm
	 cidt5FmyAtbBZb/QNFs4SB/S+dPHNwVVLrT0U3TXBKaOSno0jn7A/S8l//DO8nGB2VG2x
	 AftD/1QuGkWcIkWGjSP80QArCdYdMhXcRPgfGHi+ESsngUjrgDq+A/3CNqqHijD/84FWK
	 dZJF8G2pIxe+M4rrSZbR3cqIi9q+UU9aFCajYMvtVwKZe2qgSXd4FvNJELjWe/9q+8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890645;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=sODNELjE52KEJ6pcbmQuWi0OKFD+dFoEk4PPm+jaQkc=;
	b=3Op3yGYkb5i/UH/5QO7kaRLdkiL/V5LuEM/KbMRwRJZ5CG25J5LDTsjHu34+sRlrYmsE
	 naF9SmJV06wjrJJFr2KCvo6soCdp8eSUu4QW5n/iQgQ9QrXXu7lhNGtgBksmvea9SfHDH
	 BLUVOHFF/UVxbciPfmam3HgGVzvhx1yHXL4imKvSvQiptFta4xr4/0USsNXUBZWOlhEEw
	 ycDcOtKk4BybGTDcf6cd4yltKnHccFHSJo5jA4O431WBwecqEqFolo/f/PetSODlj6i0w
	 l4iyENvjFgdc2IY5mPbo6S+ZrHPKS6FjvCsHEnFXjiJAUYKYfhO4vn2GXvJsA3oHB3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=NIYBQa8D;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33437606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33437606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=NIYBQa8D
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B3C8F102047;
	Thu, 10 Dec 2026 09:17:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796890633;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=sODNELjE52KEJ6pcbmQuWi0OKFD+dFoEk4PPm+jaQkc=;
	b=NIYBQa8DUso27nzeRpeIZoHMvFfvlhpaS/4FraFEdxZmXQi89MmyeWizn4B+WXfo7Oj+Fg
	g6rA133/8oItNqCO2V/QV696TrJIi28pdQeqCFriu/6B53frfZBbM++g/uTUrS3RWqHRNB
	vWgQNtQ9Mc1yB0iO6D6YQ2zCCGwG9KjgQu5pIOLNrZ+ln7b/8QEKMXW2FVy1JX+JNmjykA
	gp864esr4VimcqIdwNRqDKv7PUbdtRfIbFefW+e45plJA0cd3YSuwynauiTYNGPMa/DFL/
	NQE29+gObea60lQiKbyAQHX00NtBzhkGrFNd8qizmMxf07Q2royzDS84BAd/xg==
Message-ID: <199a1013-d8ae-4602-899b-78b8fd0a016c@nabladev.com>
Date: Thu, 10 Dec 2026 08:31:11 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V3] ARM: dts: imx6ull-dhcom: Change eMMC pin configuration
To: Christoph Niedermaier <cniedermaier@dh-electronics.com>,
 linux-arm-kernel@lists.infradead.org
Cc: Pascal Zimmermann <pzimmermann@dh-electronics.com>,
 Conor Dooley <conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 kernel@dh-electronics.com, devicetree@vger.kernel.org, imx@lists.linux.dev
References: <20261207190501.19211-1-cniedermaier@dh-electronics.com>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <20261207190501.19211-1-cniedermaier@dh-electronics.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/7/26 8:05 PM, Christoph Niedermaier wrote:
> From: Pascal Zimmermann <pzimmermann@dh-electronics.com>
> 
> Tests have shown that, with the current pin configuration of the
> eMMC (usdhc2 interface) read errors can occur with the Macronix
> MX52LM04A11XVW eMMC chip. Tests conducted with all eMMC chip types
> used in the DHCOM i.MX6ULL SoM showed that there were no issues
> with the pin configuration currently used in the U-Boot. That is
> why this configuration is being adopted in Linux as well.
> 
> Fixes: 611b6c891e40 ("ARM: dts: imx6ull-dhcom: Add DH electronics DHCOM i.MX6ULL SoM and PDK2 board")
> Signed-off-by: Pascal Zimmermann <pzimmermann@dh-electronics.com>
> Co-developed-by: Christoph Niedermaier <cniedermaier@dh-electronics.com>
> Signed-off-by: Christoph Niedermaier <cniedermaier@dh-electronics.com>
Reviewed-by: Marek Vasut <marex@nabladev.com>
