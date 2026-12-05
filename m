Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430025;
	b=V3nu7S8iLwzGLUEjsxz+RVYYBDRxG/CsFspr/GMrEvBIpf8p1ZXaW4o+xcidaTbgy5Em
	 eqSTIbvaa943SHN42y/j9cScp3Ixyt3nqB+A6secOuFyM2DPkXJhNn+Xn3VxK/uJ4CwRU
	 Ua8Na1ndn5W1IUGaHE9MPDGYXt6QrEKqRjJheCD/DXMNyPzmPL+jPZc7+Ad5cKNiBOjTc
	 5ABfZJiAZiWtTbt6nv7QYZ1EPldsrEF6InmH66z7i0/OXeuPUn6xzH3gJZ7sDvjyAzJZ1
	 FdNrJZ6l4rr4hVakZawTy97Pi4p8GDeh0gB9Vi7AimMfebBytnc+HgX8qy8M/IxicEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430025;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BD8MbL6HUv9RHzIuT4ngueO1DGd97qjEjsy/dYys3Lw=;
	b=tE0uvDKxtcEzwHh0o1erbyXL+RACSAXIeGL0XsvmTltekktJkQLhAQpvHJrpR0MVc4cT
	 QyKsmI5huIioR2iEskyq04TANFva+jMLxnF6VjZnLlt9gBQVPDoVtjqfkK6A46nk5YUXj
	 RivrqEAdQUvfVullBLoNzvsS3O1u0ZRXN5Xa1CkZ9LRcBeK6KaUly0j+kosPgHXzRSlFZ
	 BedNLxUMKK/CH4iuED07dOzDrfiEUX069qbz5Yv/hfEaxAzXFAdMBqOzUo2hSVzDbRgQ+
	 H4drzdggiwf8+hqU0x3NKVj1lr2hCTyjniv13biB/UVXFdWCqPKOzV+HnJat/pv5t7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YaYLdfgT;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90CDA606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 00:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90CDA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YaYLdfgT
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A782814BF;
	Fri,  4 Dec 2026 16:20:20 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AF0BF3F7D8;
	Fri,  4 Dec 2026 16:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796430023; bh=T+wXMWNRgbLo+uSg3Q5LfCdCIk46gGLZUrSdgMlr4xg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=YaYLdfgTdlWFRvpvDf9+MjCy4TLiN1LaMK7bacHCx6KjBZxxbxS/7KGGH8sp2Fw0G
	 Irou1rHmeT9FF7M5DAhtWQP/1oeCJaElyxSJmt2/uUTbSxB87MLPmoQkMu8x5B1E0o
	 ME1g9QXTgFWGtJVLHYWIfA8lYSmrvIw2ajNwBja8=
Date: Sat, 5 Dec 2026 01:20:05 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Jernej Skrabec <jernej@kernel.org>, Samuel Holland
 <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Cristian
 Filipescu <filipescu.cristian@gmail.com>, =?UTF-8?B?T25kxZllag==?= Jirman
 <megi@xff.cz>, =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>,
 Jagan Teki <jagan@edgeble.ai>
Subject: Re: [PATCH 8/9] arm64: dts: allwinner: h6: orangepi: Drop board
 model and compatible from dtsi
Message-ID: <20261205012005.7cde7879@ryzen.lan>
In-Reply-To: <20261204171319.745792-9-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
	<20261204171319.745792-9-wens@kernel.org>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat,  5 Dec 2026 01:12:58 +0800
Chen-Yu Tsai <wens@kernel.org> wrote:

Hi,

> Every board DTS including sun50i-h6-orangepi.dtsi sets its own model
> and compatible properties. Remove the leftover OrangePi One Plus
> model and compatible from the common .dtsi file.
> 
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> all four DTBs are identical.

Yes, all boards define the model and top level compatible string, so
this patch is fine:

> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.
> 
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

Cheers,
Andre

> ---
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> index 7e97d72a7bfa..de8f570249d7 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> @@ -11,9 +11,6 @@
>  #include <dt-bindings/gpio/gpio.h>
>  
>  / {
> -	model = "OrangePi One Plus";
> -	compatible = "xunlong,orangepi-one-plus", "allwinner,sun50i-h6";
> -
>  	aliases {
>  		serial0 = &uart0;
>  	};

