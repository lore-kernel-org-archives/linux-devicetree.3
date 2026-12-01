Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115878;
	b=gZ8O+77te9pTeyOhkItEhViZColhzVymZzC2sBjXBC59jDH32wQ0hutx/n6s9VRp8MSF
	 Q7+xCfhEQe+9mcBygzVJUvP0qBp/YRUDflC6X47ts4xQ7HFnb4Afvid4VBfvawu+miiDP
	 2ZyDL/Y1waEVcoDDl9iTaeKx/nllxU6F0jUFri49BUgYwWJnxv12qrvhh0BKVtWVq63Vv
	 iSt0Jx5Ic+rO9ts7WJgUege8fpWVS0/2feT5mEY7g1ktyoSssx/PQSELA4sff962wc45I
	 dblqhsNC0kxNurPMAC2fWogEUpfiQtrdgOSYNFNcXThBFka/kR4VRc2tvlpFbf5fhcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115878;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=ySG6FOkvP37EcWVOPD3RuBWheJLv4Ve4WYxhYp+UH9Q=;
	b=s9G+Pu4nN8QEA83UAY7TW+zt8ea3lPzQ6GnaM5hFZDoPOElcz8kfXNx3q/hHI8wUosXu
	 uY1buYAsAHj/45pH6NWYurFrh4XmzUEuiucu6IGXKmJdxJBlt328DK7TJrVelhOcaKKVK
	 wVev+GuVGBeaq9yfWpdjD+xkPnWPW5mnTDRNq2jyYSoedzInrHZFjvW9r0aYbleBonc9s
	 Wl3Peb86qFyOr5t6rKSFWfcYSdmwZrWuUOFSsvgMuBNPwuSJIrl38IE1iz3N+Y1XG0LbY
	 40Yw/8o3z4Hf6pkGpNunBFFDQZZN3noHK7i9iBra9TVj0h3ArAsqsKQSCJ3hZ//Lu1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NMpqazg7;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC99606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC99606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NMpqazg7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1559A4E41750;
	Tue,  1 Dec 2026 09:04:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D8313603CB;
	Tue,  1 Dec 2026 09:04:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 37B9811EA09C2;
	Tue, 01 Dec 2026 10:04:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796115874; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=ySG6FOkvP37EcWVOPD3RuBWheJLv4Ve4WYxhYp+UH9Q=;
	b=NMpqazg7A9Hv39d39ESG4yvnrFrOs3LzrHiKVOpCuXxB9YG/CabmE6LNz2WYeJ0XUBSQsF
	/opuVCv4q0c7YP7yqDJdWMRMVq/AKBGu3M/SZAU3lA+71sGniX4gnPgwSgPOasLMNQfEng
	NGecarQrkZA+/s+P6KKTdgudGLaQIbfeO3Nw+dX+qjk09OlcACsMuNpPzilK3dtXKEet+t
	6YKdy1yEpTXkxr0n/PSZfooarXpzeNBhqjsNeLuzQALBl0KBkseDCmp+PTzQaPEAxyKc7/
	5SB+tpAJ+qfTv33jHriKpXnkoENQ6Un5TeP8qAwTRsGOOeytWrXtjvAjUKXvqA==
Message-ID: <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
Date: Tue, 1 Dec 2026 10:04:28 +0100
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
Subject: Re: [PATCH iwl-next 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
To: Joseph Telaak <joseph@telaak.dev>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/1/26 08:21, Joseph Telaak wrote:
> The MAC has no LPI support. phylink only disables EEE in a PHY when the
> MAC implements the LPI operations, so the PHY keeps its default EEE
> advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
> once a second while the link idles, and a link LED offloaded to the PHY
> no longer shows the link state.
> 
> Implement the LPI operations with no LPI capabilities, so that phylink
> disables EEE in the PHY.

I haven't looked too much into that part yet, but this seems like a shortcoming
in phylink itself. Can you look into why phylink behaves this way, and
if there's no justification, maybe address this in phylink ?

Maxime


