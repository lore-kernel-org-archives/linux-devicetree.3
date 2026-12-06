Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579389;
	b=hgn0tzu4+cDJvBdHJEC1js0x18S0SABM82RNzTIb2c+oH0jQxNk1X6jWfVNtadBYoROV
	 Xg9z4s3THjsAyFx9pfa/9iGOEodjT2hvyfEP8TY9dCwM89GzcUCLIO2bRTUzqCLbtUwHl
	 kLha9DAKwr4w77CMvNolbzKQeLmiClfz0pXLp0mmRok7PqNNrWtwyud4ic5xDWh7oASII
	 HJ6Qh/ziNuK1CWvES34tDY2qyx7DtbsqYaUUtAYmKloSXKwbz2lMa8SYzJWXq+lP82TaZ
	 Q0M1/qzbbe4+b6z27zU9oHfeosVPy97TM6k9IArczoTo9ht7meyEZxDJGTuiUD8IOkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579389;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Shmm+uiJGTNBmhD7k7IvG9qiAk+Sy/t8D9u3YWzXnTo=;
	b=16dxgOSDcfXv2lFMflWlQy8Djv+bI0f5wmY5xYRzgDETE7GVqlWkfaKKLHdKZJGjnuaL
	 W4e5dlD2BbUseKYOA11+Wi5v/xH20VP1d2ZgD9cc+6/ypOtBsCDOuOs03XlwM9fmLiCA5
	 XXdXcKCAb3suxA6qbSId99yibJZMs0AuaeQrJ3FCeMGGAbnqbtWU9wGEL/7O3N27u18Y2
	 VHusBIkOjjH3cr5mXjHQGUzDmKEcfEa/SYv97hgtn+VQLf0mBZOoAK2DgQFrnNEEP+cnX
	 sR4cxPsE6OhNayL10qa25KFcaM+2ojHtmRVwiWo7JozmOcisPifCepEkgWxMqRVjuCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZrfesVe2;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C86606A322
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 17:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C86606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZrfesVe2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 59CFCC026FA;
	Sun,  6 Dec 2026 17:49:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6A2B9601DE;
	Sun,  6 Dec 2026 17:49:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DE1A711EA16D8;
	Sun, 06 Dec 2026 18:49:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796579384; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Shmm+uiJGTNBmhD7k7IvG9qiAk+Sy/t8D9u3YWzXnTo=;
	b=ZrfesVe2ZTuzBcxoPWbcS4VmtJ1l91WUbUkwIWV6GHyj+JELrYV+7FiL2XTQNo72qw2jEP
	6EZfF6E6pnLK3liXh6bBLqzypZhnw3RoE3etGi5EhxVt0l2NMg0GZZ/nsu8lz5GWNqxwUl
	DiggelSxE9RBEeX5FvE3aDlTRPy8al96Mjxx1d1Ls5KdFMPYAZw88c0oDYdIda7FdGrmMI
	wwQOTPZLBOix8/cMigOUYM4BW4O27fmAUCmQpsiLC51KN2OlaPzVFAUwIn1SHsjukL1NnY
	6Bb73G/lir3Tq8FSE4zeNF58HqzGLE7jSs3glOVfWSmkLGSvC7f58S5tTIyVvw==
Message-ID: <5939a896-5fe7-4de3-97c4-6e1e61cde55f@bootlin.com>
Date: Sun, 6 Dec 2026 18:49:31 +0100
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
Subject: Re: [PATCH iwl-next v2 4/4] e1000: disable EEE on a CE4100 PHY under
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
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
 <20261203-e1000-phylink-v2-4-0a8f80515363@telaak.dev>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261203-e1000-phylink-v2-4-0a8f80515363@telaak.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi

On 12/3/26 07:13, Joseph Telaak wrote:
> The MAC has no LPI support. phylink only disables EEE in a PHY when the
> MAC implements the LPI operations, so the PHY keeps its default EEE
> advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
> once a second while the link idles, and a link LED offloaded to the PHY
> no longer shows the link state.
> 
> Implement the LPI operations with no LPI capabilities, so that phylink
> disables EEE in the PHY. With them, phylink also tells the PHY when it
> attaches to keep its receive clock running in LPI, as
> eee_rx_clk_stop_enable stays false.
> 
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
>  drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
> index 1ac21f2c18b8..a8ca9bb95a8e 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
> @@ -1076,10 +1076,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
>  	mutex_unlock(&adapter->phylink_lock);
>  }
>  
> +/* The MAC has no LPI. LPI operations with no LPI capabilities tell
> + * phylink so, and it disables EEE in the PHY.
> + */
> +static void e1000_mac_disable_tx_lpi(struct phylink_config *config)
> +{
> +}
> +
> +static int e1000_mac_enable_tx_lpi(struct phylink_config *config, u32 timer,
> +				   bool tx_clk_stop)
> +{
> +	/* Never called: no LPI capabilities */
> +	return 0;
> +}
> +
>  static const struct phylink_mac_ops e1000_phylink_mac_ops = {
>  	.mac_config = e1000_mac_config,
>  	.mac_link_down = e1000_mac_link_down,
>  	.mac_link_up = e1000_mac_link_up,
> +	.mac_disable_tx_lpi = e1000_mac_disable_tx_lpi,
> +	.mac_enable_tx_lpi = e1000_mac_enable_tx_lpi,
>  };
>  
>  /**
> 

