Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118141;
	b=OHGGiM7M03X92wI/aQCky39UYp8E/Mzm3GVykM23NlEi8XZeA3DhGI/tJDrbDvUK07BW
	 dwjpb+sGaIkxKV9N4TCy9EAqv39S7+EVbSLKxC71GDPm9jr+JyCuvNX6EbwnJsH2nuA2z
	 DRAie/LEuzelizd7TUGsc98hd/DA1gK87/BJGPpvFHOkcFs7+rgNVZu2In+MpCQ7DuqOC
	 a98Fg69GYfC7bjcypEYcFzJL45eyI6eNyY3GQxdTIjWbiyJuXYEny5whf+bGYqaWw3XZD
	 SnvFJmqFEhAUqUstfc2T+/tmmvfWJQYkplPY/wBWcFlCXSZN/TlV9/esinK48QgrPZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118141;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=rvRWo6dqGXMe89+3JrZryLztGAtqp7HKO+XlafHV3aw=;
	b=zL7RVbWKEA/btuVB/CPqs1l9ULf5+DSxDQCzl9JwjxHr48kooX8SZuVCK1r8hdnsVPK6
	 zaNOPQ+MOpHTUmKK/q3LFgzBAoKW6Fj/cAdXYgnCkTHf8V8cUlop1pJSth40T1sujmRl+
	 YC2+aof+HXTEMai4wfNMFF3oxRzhbe4nDNqR5rONxL9VzlcmR0BJUKneu0NXA30jXWRHm
	 9XqWOuJDaA5ydJE7FBg9JSm/ydM8BjCvdG7z0DsbDyh2hn4wXhOOln7pPJEAP6Dt6Fhjk
	 XsgmmVi5cxpw1DNQl0MdNayJjr+hS5EA28fMrGTrXmuGw5ad8yOODS3eEhlSzjlTPUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b6kr1ut5;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC840606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC840606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b6kr1ut5
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 32B801A18AC;
	Tue,  1 Dec 2026 09:42:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F1DA3603CB;
	Tue,  1 Dec 2026 09:42:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3811F11EA0B38;
	Tue, 01 Dec 2026 10:42:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796118134; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=rvRWo6dqGXMe89+3JrZryLztGAtqp7HKO+XlafHV3aw=;
	b=b6kr1ut5+5Ytxy/Y5fRhBuAYhOd3vyMzVZf/qleZQLqfksKBHeZAtSFNRUWXQIRmEEn0gS
	a2Db1e3OCAQHqVROCgFApPTI6K8cScXuTtXBWKIZ1lI8yC9aw7YCbJRv7fS8aNwo3IUw93
	l9IijLVci+1SsSVKAOHOCce141rv4YYrf/kiDofla7XLH1lbPx0kBivNLSBFDvqLRsziwC
	lIYpCW49jUVrv0avCIJIBV5KU0344h4NQI+1yhFwty1UR6a6sQYOOEaOEZPBWTD3AHpXME
	+tk5FOktGozTNMhR4WEsA1i/UhTmyrHV3JPfK6iX7sPseGy9mcztZjZn6E3GhQ==
Message-ID: <0cbf3fdb-3e8c-4bec-afcc-203a5ebaa786@bootlin.com>
Date: Tue, 1 Dec 2026 10:42:04 +0100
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
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev>
 <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
 <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/1/26 10:24, Joseph Telaak wrote:
> Hi Maxime,
> 
> On 12/1/26, Maxime Chevallier wrote:
>> I haven't looked too much into that part yet, but this seems like a shortcoming
>> in phylink itself. Can you look into why phylink behaves this way, and
>> if there's no justification, maybe address this in phylink ?
> 
> I looked, and it is on purpose. When phylink gained EEE management in
> 03abf2a7c654 ("net: phylink: add EEE management"), it kept the old
> behavior for MACs without the LPI operations, since those may still
> handle EEE themselves and pass get_eee/set_eee straight to the PHY.
> Disabling EEE in the PHY would break them. The same commit describes
> providing the operations with no LPI capabilities as the way for a MAC
> to say it has no EEE, which is what this patch does.

Ah alright, thanks for looking this up then :)

Maxime

