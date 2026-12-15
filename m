Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371462;
	b=SmfWn3qYQrYCWvSQVDGaxBn2117CyFTvHe2x+g4Qk/qPk6QThwlfLOu3wplju1Fp9LJb
	 g5pmOGI141UYczK+SG1f/UGr6lxRhc2lP5WQlp9mXuq9OZWBi4BVT60/iC4XnimAOXwO9
	 +duEyurC3WFRCA7nEDBr/caRx2iHYk5TOrTLoEKvRIazL69GWPpwSCJGVdkHUsnNxpqyz
	 mIRAV1/5s1mFMraAoHn7ENQxePoGMt/BByTikdF6e0NfMECa7yaGC4CmqIdTvognrK1L7
	 pH/IUcmsOtQ83mKjs18leAmUIpBp406VmcFrNVKg3lgDHpf0LOYywTMINcXOM5T1gqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371462;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QsTaiHqsgoWowbsPDHst/WX5Tg8SpVhESi7W99HjJ18=;
	b=A8nd7TjrKyqhTQHdPnZsP7BxfvN8KqO3cy6Z3R1h5o8u1gULtWUmwZffBH3Hz+ZSnoaR
	 xSfMZMO8+dHOs1dJ+YIpkdkglRcY67n0foXWR2KdNrxZ9qY9Ysno/SJ5w9u6laD3wVm9G
	 94uzOnljQWAi5Av5D0Yqi/WpU6KEn9J/WuZJoqPayROhRWnOuw0kaFjVwLIxHq+dmGEf0
	 I0RBedeaJoTJRTD8ukz+y5po+lQP7dZr2h3IRAKLHAPR9G3x985X8XONQqzmCVlJ+Hy8y
	 Lse3CFtnauey3NtIYBXaufngswFCnVUZzl9+C8mmpehW0+2YMbwtWyXkFzrehgJGpAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="jy6bL/0n";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB69C606A6A5
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 21:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB69C606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=jy6bL/0n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=QsTa
	iHqsgoWowbsPDHst/WX5Tg8SpVhESi7W99HjJ18=; b=jy6bL/0nqUVpXcspopQz
	VgGDoumP+vygCMfkjtD3ex4R0iQ06RpZzAeHP+KomwIPASgl87rNCTPFECMiKwaD
	3H7morvJazGSrzrXBshTqI6r+FQ3kxT/XFYla0dtCBEzPLNxO/+5RoiPSqrJOi6M
	7joD17o6eAadtWiXkdhSAVr5t+fAdEuvsJW05e2qgK42KDMMh2rnib/3VNlXiCHe
	nVyQS9HncQgwMfrNsJxZaWgftVTdrqi9zP+S71wWwIaMnMqByUR71IRIQUD1U1C/
	LRwpytPbu7iL4y6Dez26HuV6cdWgGCG4vmUHxWHVS/sxCLYW6WsvqQrcrl86UrOH
	yA==
Received: (qmail 782897 invoked from network); 15 Dec 2026 22:50:55 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 22:50:55 +0100
X-UD-Smtp-Session: l3s3148p1@nJ8VJ7NixqoujnuH
Date: Tue, 15 Dec 2026 22:50:54 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-i2c@vger.kernel.org
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: i2c: use inclusive language in macro name
Message-ID: <ayG2PrDh4Hx_G5Vm@shikoro>
References: <20261215140855.7567-2-wsa+renesas@sang-engineering.com>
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
In-Reply-To: <20261215140855.7567-2-wsa+renesas@sang-engineering.com>

On Tue, Dec 15, 2026 at 03:08:56PM +0100, Wolfram Sang wrote:
> The official I2C terminology is "target", so switch to it while staying
> backwards compatible.
> 
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Applied to my for-andi branch, thanks!

