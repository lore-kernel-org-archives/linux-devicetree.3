Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427721;
	b=abS3RNtezHrzoEILvsUQX+LXYVDci2fdvrTf/ImPVvZXhYBjXfazT4ZqWLQ1c2hmrRsV
	 ZIDmZPvyun8MtAi0Ucoqd1gdwRBe64NMEZ5B74Xyzu6HuG8rb+TrcnYEHu/vBKevAETMe
	 yW3ewzIX7NcHOH+BsjGtwVrR98SlJQ3RjPYvgb8ZWjh46+NUb6P6Dx+8eQBaL6dhiIN4j
	 Xy1kLOQf4X3oisuHMFRsUjoOjhHOHeBBE+jL6Fgaua1FlIN2zsswDiYquBECNc0VhpELD
	 m/gPb82cg03azKJD+lEbbu8qERYhrFtBssXyL+jw0ALcoMjzDRzUrkOvghOymRFpMTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=meYhrlGz7BtySK/ZRcCMWthi+W93iUAuLU6Elc1wcZE=;
	b=4eKjzPJKaDNVKcZNEtj5FN3HIFVffYl8CGw/qtVi56Ohd/S9y+kzK0Qz3z8KxGzJBqdP
	 ZKgJR72ykGhGI3maUCafMp/rWAh7Gijuku5FAwskHUcc7VMiJsNwCjK0KQ1B/AkdcnIX2
	 01Q3lrfNH+8CwVtIs4jl3B7oqbm+MoQkQpXw+CDB1JICFw80jBP2RR7wTguO7zi3WgpJK
	 m/jhhnbzCEbMgFf+ptHYIlCkNdXlhKDFcM5PdK3TqGi9cLq5L/61Sjc81Xx1Y7dN30Bl5
	 RsPxoKMvF6zvEhd4To86A41iIKuGgh55I4OOTJJM3FwbbIS50kqyGpJ2lCf1sgd5Oxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOaJ5NN4;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759C1606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 759C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOaJ5NN4
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso2344248a12.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797427720; x=1798032520; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=meYhrlGz7BtySK/ZRcCMWthi+W93iUAuLU6Elc1wcZE=;
        b=KOaJ5NN4QOhtjK8VsNDTVcxjkcLgUie3QG5mXB/USbI3nhWmpNybPEvDMZWcz9UBs2
         H01V0WqBVvhIz3a8EOqfXuFvQEBkMh+KJL8H/BR72iCnRnMq9SGKziyYL3zhfQMQe1kP
         J48egnSrb5Qwkq7rc5/KamZ64SMgBsYgV5R0aN1PzZyf7oyI7xGj5DApIWzj52rcrzfG
         X3pBJwBDRKimMUnpb/zgx4nTXn6zlD3VN9CmuV5cktou7s4/sxdnV3XTCkpCwRuEoNVk
         8gSaSU7j9XBBQB3AWAFsWZsTvdCdBuGCweERAa6TxlcRdoKToJgi53utZStKz+FcEKgM
         ZiMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427720; x=1798032520;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meYhrlGz7BtySK/ZRcCMWthi+W93iUAuLU6Elc1wcZE=;
        b=OSamdpoX/SNE2Tq96HDp/XsDzPI5QKu6PzAvxO3GdQiEETugYGygxrln/q1X5+2VoU
         5ZtXP31s5gvhHVjG3W228s/cACxwX9gLI2XZqAX3MZM34667hv4Gnv0fVyBjqm/Jsh0i
         R0hMZOYzHgY3/s126DjnVRxdIwYLWr6Uo3cMCnEyI0DEHmpvniTWOgs1SBIpFKl8BIwO
         YLRUYuG6y59um5nzLPzEoaXeXafqos7xOxnkPBa9cQcSqEUaaRT7F11SSWjTZUmbxbni
         iebokjphB9qq2xvMYXIVlbdMYcXAqxtyeDzZlvgQg1r2KEfX66It64ZbXje0hOpkpsba
         nJzA==
X-Forwarded-Encrypted: i=1; AL+hErGBmQFswA1YAxGrMsxgeqXbT3axW58mza0jbht0UIBkgA45kWPmwNKl7x17Ms1K/+eZpTchzb0qUUeW@vger.kernel.org
X-Gm-Message-State: AB4q+uEKqPrgwb0Eozf2Kg6T1WWVBOIhLcx1CqnQyzoiCHDxG7XMdN3d
	j/GoWim5yVgx5Zq9zRTXg20HKYoh3Of94MFF1rxZuTUw90gmjj1/rv9Q
X-Gm-Gg: AZFdTZdsIoSWuJ19kQDbXqhUEJP/IGK9K3oZAwDnDLuZ0Ymj2iaddEN08u69Lhzzcbw
	kzCdDSb3eKri5IZpWSD8OBpcCQPm0a1yVmlNSf78ryPGmcFwfUraMQNCZmR8y3ErSdG2vgqCse8
	jiPFGzXGGosy7aNVkQkUEFGkYYaRnKw/wIcvzQHSSDACZQTRHEITOxazPIfP5mRQXaDDzKZWVbN
	BwN7RXT397WUy1BJxoozWoyKLuvzIgwLswEYQEn7aMPV3S80nEgLcsLMI3+AgZIfT+iOMLxUz1Z
	Mpwj7S1XcrfoOOJ0kqGxkLEIPcNyhzl1azuUZXiJhchuv7L+BAEe0Lj+ibuV/n6LOtNC5LcNHHr
	3EcICJM1fOlMntCvNWUPhbjzDv4G+MGTFygQLzFwrcG8UatVJrMalp4I9+kwp3kvPhuOWlBQbjw
	V45IOZ9n4XWISBYJn3fyScfNLZ9kNoBtoHOBJbaMVnutBULntACr1ejsv46AI1ODHWCnFj8igVG
	gGK2FtECLAl/GGngfzR7bWLskJavvUgG8OWpaW3WNR5CTH34il9cMvM+gKnyCSuDukS06g5+AOF
	SNWUc8OYlYtAg1gZgcTG3tcy4eo52TsiQ88w/twWAK/vxb5a/flUYD9uTnBLO6HO9O/qLtluhV0
	nDCw6lL78dW7v
X-Received: by 2002:a05:6402:274c:b0:6c6:7d64:4bfa with SMTP id 4fb4d7f45d1cf-6c93330fc15mr2064389a12.23.1797427719452;
        Wed, 16 Dec 2026 05:28:39 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm6055092f8f.59.2026.12.16.05.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:28:39 -0800 (PST)
Date: Wed, 16 Dec 2026 13:28:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 roman@damex.org, maxime.chevallier@bootlin.com, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com,
 devicetree@vger.kernel.org, Netdev Sashiko <netdev-bot+sashiko@kernel.org>
Subject: Re: [PATCH net-next v3 02/10] net: pse-pd: Add a voltage check to
 avoid integer overflow
Message-ID: <20261216132833.54ac9775@pumpkin>
In-Reply-To: <20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
References: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
	<20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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

On Tue, 15 Dec 2026 10:49:57 +0100
"Kory Maincent (AddSecure)" <kory.maincent@bootlin.com> wrote:

> The calculation of uA in pse_pi_get/set_current_limit() can overflow an
> int if the power is at its maximum of 99900 mW and the voltage is below
> 46.5 mV. As the PoE standard specifies the operating voltage to be
> between 44 V and 57 V, this overflow is highly theoretical. Let's still
> fix it in the code to avoid such an issue.
> 
> Reported-by: Netdev Sashiko <netdev-bot+sashiko@kernel.org>
> Link: https://lore.kernel.org/all/179686506770.3148.2838849342671972061@kernel.org/
> Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
> ---
> 
> Changes in v3:
> - New patch
> ---
>  drivers/net/pse-pd/pse_core.c | 14 ++++++++++++++
>  include/linux/pse-pd/pse.h    |  2 ++
>  2 files changed, 16 insertions(+)
> 
> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index ae31175921a07..515a0e0026cb9 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c
> @@ -785,6 +785,11 @@ static int pse_pi_get_current_limit(struct regulator_dev *rdev)
>  	}
>  	if (ret < 0)
>  		goto out;
> +	if (ret < MIN_PI_UV) {
> +		dev_err(pcdev->dev, "Voltage too low\n");
> +		ret = -ERANGE;
> +		goto out;
> +	}

There is a check for 0 a bit higher up.
Why not merge them?
And put both the read value and the limit into the error message.

If the read voltage is a measured voltage then I'd also allow values
that are 'a bit low'.
It isn't entirely helpful to say 'error' when resistive losses have
reduced the voltage to 43V.

David



>  	uV = ret;
>  
>  	tmp_64 = mW;
> @@ -822,6 +827,11 @@ static int pse_pi_set_current_limit(struct regulator_dev *rdev, int min_uA,
>  	}
>  	if (ret < 0)
>  		goto out;
> +	if (ret < MIN_PI_UV) {
> +		dev_err(pcdev->dev, "Voltage too low\n");
> +		ret = -ERANGE;
> +		goto out;
> +	}
>  
>  	tmp_64 = ret;
>  	tmp_64 *= max_uA;
> @@ -1976,6 +1986,10 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
>  			       "Error reading PSE voltage");
>  		return ret;
>  	}
> +	if (ret < MIN_PI_UV) {
> +		NL_SET_ERR_MSG(extack, "Voltage too low");
> +		return -ERANGE;
> +	}
>  	uV = ret;
>  
>  	tmp_64 = pw_limit;
> diff --git a/include/linux/pse-pd/pse.h b/include/linux/pse-pd/pse.h
> index 17738ffcd224f..c0c83b5b0873f 100644
> --- a/include/linux/pse-pd/pse.h
> +++ b/include/linux/pse-pd/pse.h
> @@ -16,6 +16,8 @@
>  #define MAX_PI_CURRENT 1920000
>  /* Maximum power in mW according to IEEE 802.3-2022 Table 145-16 */
>  #define MAX_PI_PW 99900
> +/* Minimum voltage in uV according to IEEE 802.3-2022 Table 33-11 */
> +#define MIN_PI_UV 44000000
>  
>  struct net_device;
>  struct phy_device;
> 

