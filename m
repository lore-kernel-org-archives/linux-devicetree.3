Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206862;
	b=E7HEMi7tsk44AkTyHnZYDDnRjzn2xLEaIlmDHGisX3Jp+fozfdxt0v6t8QxguLQYRs5G
	 27iZKfikTgL0H1VkBoe6ExdV8u3aqjGnSv/BAJKb2YAVtMTUyXtGkAARXL9SyqJkFoF3I
	 y3GCJj8Q0X8bvJDmcezGN6JlVXG6CGtY+IHFMB1wBPzPTSBOXzCD6GAWQfH1iIiOkenzx
	 PFSA8/35fs20DUldNthR2LD0UCHvZ0mk2g7sDGtYRHECwgOFzHfohZmLq5uPF2RJaebHV
	 O9hdvIopP+7ynd0b98WOSEi1KAjfilWKUCf9NPS/Ryp7eXebiOO8plyft+xCONJKWvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206862;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=eVVUVYvXSNeWTW0vhBtO6sGOHlVCZiHRbSfhme3JCDA=;
	b=qEBWzVl/qqKuDSq6g42owxPGEZ7QePbq/cNoPfiLeSdwZBCbJ5HUJyvA0/qdlcHgXZM5
	 1Y+CNGuX5vPvQ7G1KC7QEvkABvPiTY1jCDJS9cnqLoh+/WV1OguK/TmphzM8RSaTuE9MB
	 P1Z8CmxD8Kc2dwGZMWi/4zvR30TRD9vPzHjhkwmmevmwQk90+8iVdc/WGTUreQvyD4XJW
	 dTh9xpV82/bKmTxqHMqKIZiJJwXww9jdcwkRvgKDcM5IdthBUtcT4fg47prdBKi6HAlAs
	 R+97c7OFYev3MS+boSfdo32XHFby1ek33rQQvO0Xw/Q0vvTHy/Fk7CwCjV9yQ30B42A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Xvo3Lgb0;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C0F1606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C0F1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Xvo3Lgb0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=eVVU
	VYvXSNeWTW0vhBtO6sGOHlVCZiHRbSfhme3JCDA=; b=Xvo3Lgb08wSskiuKYyFN
	iUpuFErt/jWJ5DDsn6x3TOShffmrK7DKW+BFAt+qcvx9Z0P2nKOhS6vz9NrV18p6
	tvE2xbzAayRRwsIPC55iIFYRaTRBurytOl4JxXe1pskIpWnYCKGPkIB5pY/JZ+b3
	MlpnsYgX9CLQEyF06WoKdX7VOZXyM3jiO8wJ4aCQMAe+VlVPHFL9mlKio6V8nWbx
	uvM8N50/Wjg5603HviPxH+j/GqwAjohgvVF+Wtr7MLtgXD4pP3tngrhrhUUClOpq
	keFRaIAUJPIO4MR44tlW00cQ2YFz7rmOrzLqaFYYwZEW7yA1HbWNfgbUoe/e0Jx/
	LA==
Received: (qmail 702745 invoked from network); 2 Dec 2026 11:20:59 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 11:20:59 +0100
X-UD-Smtp-Session: l3s3148p1@VHvF/6Nh6KgujnvT
Date: Wed, 2 Dec 2026 11:20:58 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clegoffic@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH v7 12/14] pmdomain: renesas: r8a78000: Shrink IDs to 16
 bits
Message-ID: <aw_xCrr0xcbaifXL@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <ee34f3e1714fb4f7759d07e33a9433db6f9b44a2.1796043912.git.geert+renesas@glider.be>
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
In-Reply-To: <ee34f3e1714fb4f7759d07e33a9433db6f9b44a2.1796043912.git.geert+renesas@glider.be>

On Mon, Nov 30, 2026 at 02:12:43PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Reduce table size by shrinking hardware module IDs from 32 to 16 bits,
> which is still plenty.
> 
> While at it, use u32 to store of_phandle_args.args[1] in
> r8a78000_mdlc_attach_dev().
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

