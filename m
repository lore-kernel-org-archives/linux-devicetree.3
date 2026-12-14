Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258745;
	b=4qO9D2B9PiAhwaBO8CRiF3SKN8GK+MLF9IgbaFzATBLjv3S00l0PDjDqlobZOy94bIAf
	 wzKU9tZDTJacIpQnUumL80PGVOcdLVME/0RXCZgdS9pGrG7CjFuGC0cLx8DfVeDhX6UH2
	 3nTNzHeQsuz+U6xh5rx3iedZePbRVB0F5P5FOk7ID730BAPBNflJURC+CnK7B0KWSjfJA
	 kxn0AeWltb2CDD5DabD1Cm/aCKsWLjGuhUTpGs1s8jHpVNbfcgZ+CSX0aCmUKASk3v6mw
	 708ZuwNlEqTcOcl5KZ+5jI6m1OmkHPjx+R99wS9ZM2fEXpsAMOUEXCfd5Cv9pypXssw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258745;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=TSoViAAWnPzaZFNHLjCzCJCRDaqO8gW4gi2YbxdZqWo=;
	b=5VjPt0Fv9B2bnKw+vhZaE4yoRPXmh7TJaD44QMS3PYUrdZd7koMMr93SA0lO3Sxcx73m
	 zJgeMQdSNxt6SzJ8JQ6w+EjF8KFGqi/YJxIDN24AEM1CND/5zTR1638ShDLLWPVC/i1jf
	 BQvesXgmBrtX0I06uPk7N6cSD4pHQ23VnViAiCdF7NAyFihF12HAnRO/MfZnK1e/zDrEs
	 gsDTD2SYpnQszvu5TgvwEzOHDbiUpPifs0TMf/GQ7Mq+8PLYu75XC6pFVskSEaaZluqQw
	 5hDcUt7nNFy8tNOb3IhlqdKkM/4P4zwbY2lqdn+2d3USOgcsOyIMUgdVNJTtD+EVq0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DKBW4M94;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B09E606A32F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B09E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DKBW4M94
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C7C7AC0A2BB;
	Mon, 14 Dec 2026 14:32:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6368D60223;
	Mon, 14 Dec 2026 14:32:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B66F511ED2DC2;
	Mon, 14 Dec 2026 15:32:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797258741; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=TSoViAAWnPzaZFNHLjCzCJCRDaqO8gW4gi2YbxdZqWo=;
	b=DKBW4M94EQXZP6z65J9uA5D8UU7xXiZG0Tadkm9mKxD6eI5eCBpkWCbMaCTN/jWeCZZ/yK
	MZhdEGJcq0/EeKRqNJqs3tN+KLWtudhEiSzlnNLteMDCsRpG0dJVHo35iFVj71iFay6/y3
	ltJV70yP0yzg9KdM6USgw3WmT1DRaZ/933mGw2tnEQXrHSjMJemCL92NOwMEv08uT2kQo4
	mfdKEeQpjPr0U7x+Et27ApQv9fFNecfcZPRd1SOkJe5dIqF1j7P5NsvJl6QCnESLU8R8CN
	qAkQu32HgdUQIZGd1nBXRiIEVe1bZuIzM+LS3tAAwJlzxVpI9yo13lqJhAr9rg==
Message-ID: <eb0d529c-6b76-4404-92ec-1052e2936bcb@bootlin.com>
Date: Mon, 14 Dec 2026 15:32:15 +0100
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
Subject: Re: [PATCH net-next v2 2/8] net: pse-pd: Add helpers to convert
 between mW and uA
To: Roman Kuzmitskii <roman@damex.org>
Cc: netdev-bot+sashiko@kernel.org, o.rempel@pengutronix.de,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, maxime.chevallier@bootlin.com,
 thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com,
 devicetree@vger.kernel.org
References: <c13bed0e-4684-4401-a292-f710de933804@bootlin.com>
 <89BDB1B7-5D9D-4948-9B09-E6EEC7370A35@damex.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <89BDB1B7-5D9D-4948-9B09-E6EEC7370A35@damex.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/10/26 20:38, Roman Kuzmitskii wrote:
> Lets ignore passive poe
> 
> Many devices easily handle +/-20% ir similar spikes. I have devices that handle between 40v and 57v easily.
> 
> Those are rate for 48v on box. 802.3af seem to want 44-57v

Can you give me one chip example?
I have just verified and the one currently supported upstream follow the 
44V minimum standard.

Regards,
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

