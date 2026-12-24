Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151509;
	b=dWWF77IJ/aS4MGJJUXC0WisAZzop1ZFgZCdoN6KfMugrRa5VYgLNIYPjXydqrQNsdCO2
	 GKDfhNyy3rnUNP1rP9LU8Z04uSgLLcJoiNTVrRPRehP5CAPpaMuMOEuiOmsh0+WvwTGwz
	 LT2358iYGnRZriA1VHHC2696aPYSXQkElb+l06AFtyVGW/+QVERVfnP6PWVJyvr4UKmAM
	 sXWCNeGHwzbdY5FKlp4BMlgXTZn5+UG91E4Q/myIw086OQppeJUylFMSO+LqNXCLDy1Lu
	 eEtt1k5pLXTd7UaG+yA2x07zBPAeduIovRl6abPOgzXRPJILuxCtKtpi0n6YqeP19Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151509;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=AQ9QNkCxDUIfqr6JkxxrmwKpNR0RSmzCSI0x0SnG6tY=;
	b=pbwVhd4EyNGQqJ77moYw7sQ9pNGrvDXDnZKdhf9sHb+IQx+RFyDXqgH/9vFdvTFbsBA6
	 3WJXXIYY8bmAd3BCcxT/QL6YBqlBCp/KzIBKx121sffZaaEaIO/P82ncuFT3jgtnQh0jY
	 w/+asbhp17blJtRAh4T4me2Qv5pOkEcDv6U9WJ8Kt15eOpS+cQbrtNrb+3AVGu9hakXLO
	 Q0bUwp9ZG/ROtkJY2UIgou4iXX4uZoxh1higpA9PKNXkKeZmQ9EIm+V2gTsTXCqeJ3lbI
	 6IYfFtA/02wXx26TRe+FdUKrzXtXkCTxWEFbvi/fzD1GjLfev65RjrYnO+pgs00Sqdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bydra.dev;
	spf=pass smtp.mailfrom=bydra.dev;
	dkim=pass header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=QTLjF0fr;
	arc=none smtp.remote-ip=136.175.108.124
Received: from mail-108-mta124.mxroute.com (mail-108-mta124.mxroute.com [136.175.108.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05370606A321
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 22:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05370606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bydra.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=QTLjF0fr
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta124.mxroute.com (ZoneMTA) with ESMTPSA id 1a2aa2e7632000b42b.00b
 for <devicetree@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 24 Dec 2026 22:31:41 +0000
X-Zone-Loop: 125f6372c1a00915d8661ef756492e079d564c5f8159
Received: by filter007.mxroute.com (Postfix) id 4jwNrR3XMwzWZYy;
	Thu, 24 Dec 2026 22:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bydra.dev;
	s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=AQ9QNkCxDUIfqr6JkxxrmwKpNR0RSmzCSI0x0SnG6tY=; b=QTLjF0
	frOI2sE0bLjaInwp5dcnfJfzorn5GX8C55Q4kvzc4ICrAl3P9ihL0KhqI3rWnEXUdQWKWUsG31jW3
	ld0jktyIJKJDVN7jGMmsatkj1VTh6VXiKizSD89RRSsERtqtnOudjAcDK0JDqpyv1C3YdVL0/44i+
	I6Bi82Z44v0k0DSYzhNzUa35H4zcaFQv6PhnmJfFfZ1ha1i1u3xQSEjb3dLZ9TH/Sl2R2LJt3k+Vf
	z12oX516FtTk0cRdTOacBWQQZXBVP9B5kolrfyTHx6IMKQpekx4iIYTaa9PUDNUrri9xMXROx0N5r
	vKpgKXddCP970GKgNH8bGlFpqf+A==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <oss@bydra.dev>)
	id 1xgrLP-00000009ukz-36Zo;
	Thu, 24 Dec 2026 23:31:32 +0100
From: Dra <oss@bydra.dev>
To: prcups@krgm.moe
Cc: andersson@kernel.org,
	abelvesa@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	taniya.das@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] clk: qcom: Add the Netrani global clock controller
Date: Fri, 25 Dec 2026 09:31:21 +1100
Message-ID: <20261224223121.97870-1-oss@bydra.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261125-netrani-clock-v3-v3-2-9b19d320f422@krgm.moe>
References: <20261125-netrani-clock-v3-v3-2-9b19d320f422@krgm.moe>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: oss@bydra.dev

On 25 Nov 2026, SignKirigami wrote:
> +static const struct freq_tbl ftbl_gcc_ufs_phy_ice_core_clk_src[] = {
> +	F(100000000, P_GCC_GPLL0_OUT_MAIN, 6, 0, 0),
> +	F(200000000, P_GCC_GPLL0_OUT_MAIN, 3, 0, 0),
> +	F(403000000, P_GCC_GPLL4_OUT_MAIN, 2, 0, 0),
> +	{ }
> +};

Is the 403 MHz UFS ICE rate specific to SM7435?

I'm investigating mainline support for the Motorola Moto G57 (SM6435).
Motorola's related parrot driver lists 75, 150 and 300 MHz for the
clock at the same register offset (0x87074) [1]. Its device tree
specifies 300 MHz as the maximum for core_clk_ice [2].

With the ceiling lookup, a 300 MHz request would select the 403 MHz
entry in this patch. Do you know whether the two SoCs need different
rate tables here?

I compared the sources with AI assistance and haven't tested this
driver on hardware.

Thanks,
Dra

[1] https://github.com/MotorolaMobilityLLC/kernel-msm/blob/b51ed36a9427c98d59eec120854b9c68611fdefe/drivers/clk/qcom/gcc-parrot.c#L1076-L1103
[2] https://github.com/MotorolaMobilityLLC/kernel-devicetree/blob/64a11ce2c479de36e0fb0a4bc036cfd2780cd182/qcom/parrot.dtsi#L1918-L1947
