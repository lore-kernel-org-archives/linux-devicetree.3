Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173555;
	b=3BQ+eq+jYpD4TE+F1QrHIWLgvDjV9Hz74q31mlICMdeNhRUeFAVGbfiMvg5zqp4ELl0z
	 ePj28GhUeuEjiHWSb3TSO2kOQlgGcGIeqXF4VDiLLrmv7Opuvkq5w2NLdf/ulkmrpM58h
	 HvMFawOSBggFzFAuPGMJ9h61C+FUiDMm4HEwmAY9pueA6MWufJsHD/d2eKofB+jr0XOHD
	 XX7CzkKrbWcPmVE+h4f4FvizqT9TFnrYTrrwAR4zPQyFf+q+RWQINrnejtMtoCd0/NTGL
	 FYewOYu4YLkDecoC4jRLbLDV0tzqFatBMLsJ5aJK3MSp+2w6fTCfZRSkbYMfjgiWVew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173555;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=SPImumMDY1BQYGlCCUPIB5CAZ3elKyLQ/XMDSWq7JlA=;
	b=Z74U3IVJowzKfjzVQTUS1u+E8HG3LODpWRPG7SX/SEydYUz50mTlOSYA27wVBvj7DgLJ
	 KXbwWyOUdU2gAGTKWX5rhmhIwbsweUdqumYR82DLRzPtOOJrDjpQN5SazSRWZfX9KHgHd
	 5RXEzKh5zGt61zE29NCJ6Ul+cwq0/gTTp2V4/qFZdrpvT1JLqN+fyWkq/Oq7N6NtQQqRz
	 bX6nD33tFCmvrJorhVJOnPH8phDwHMvjIo1hz1xUgKW22PxUQSfeGEn0Z2jxmYLrT9Xy5
	 D8aR361sPd6I/97t0RUYj+71Hl5xdMsPbcc+zfoGmHM4EzE2kwW0U7Gj32+yujuaq/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=awTDhxW2;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3944D606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 14:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3944D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=awTDhxW2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=SPImumMDY1BQYGlCCUPIB5CAZ3elKyLQ/XMDSWq7JlA=; b=awTDhxW2P+Mglq5lRUsuFQiklL
	3264wHPx6u2W5BmyxFfaWdk/i572Q20RpoB8pK7hg5vl2lwlS3+oRmv7GxaOtmjWC+FYl+o02VxHt
	Lv6CmlSNUVUECFVAgGktNCjYpFAiGI03nE77Xw97137pz8O4/rKubPbnF/lUU9ERb4zk=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xckwC-004w7Y-5A; Sun, 13 Dec 2026 15:52:32 +0100
Date: Sun, 13 Dec 2026 15:52:32 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Rosen Penev <rosenp@gmail.com>
Cc: devicetree@vger.kernel.org,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"moderated list:ARM/Marvell Dove/MV78xx0/Orion SOC support" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] ARM: dts: marvell: orion5x: describe the SPI controller
 clock
Message-ID: <c47fbf07-55be-4384-919b-5ea94b6c0fa5@lunn.ch>
References: <20261212223955.127814-1-rosenp@gmail.com>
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
In-Reply-To: <20261212223955.127814-1-rosenp@gmail.com>

On Sat, Dec 12, 2026 at 02:39:55PM -0800, Rosen Penev wrote:
> The marvell,orion-spi binding requires a clocks property, but the
> orion5x SPI node has none, unlike the kirkwood and dove ones. dtbs_check
> does not notice because the node is disabled in the dtsi, but a board
> that enables it gets:
> 
>   spi@10600 (marvell,orion-spi): 'clocks' is a required property
> 
> The controller runs from TCLK. Describe it, as the other orion5x nodes
> and dove.dtsi already do.

The clock is not gateable on Orion5x, which is why it works. But TCLK
is the clock used.

> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
