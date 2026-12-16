Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427201;
	b=tPeNZINBxgLdCwcEkH1ZY2BvYW+ge25vpoPZ6qiqzeSAODmReeAMyHP5+L8267shA67p
	 ForDdUU5U/6aASwkk2Z189+fb6fpS1ya27ruUX+Vjfpyv7YLDGwmRuu1dt44ALJZdFb4p
	 uFpZ6bIdl3ltRZMqD6FY7bD0OHEEmHz/VWn927JZxEFOyWLaytZIVg3g07d2PyFMj+zsx
	 kE21NBzOfn2XCZnOEwdACRyiAh1SvPIgsHRX8+1hKIGSxmLVm977lr5ow7LGPCoOYPgLe
	 yF9/LPzahC9UnDHl6fcoQY4+ypGz0Jb0YfgZf/H3lY+lPl0NuM7zHnipLHRsqCp4N0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=;
	b=DSI30ZL2e1V+4p1OZlZ/ESOIt2Eey07nUQeW6U3++T8+BnuhbJGqEzb4zHfduOxfe2Gq
	 74kyGv7W3omlxQkLHzAf62v8k4S8cw9YdoyxbEb06dKTSgJT112hHuQ+MBeLYRxhg/NqH
	 D7FGPwkDrIizt7oM8SN8YzS6Z+YZj2nDHWC/trzJWliGdZYAIsE2oTwgI9kUUrsvngceu
	 UpR5RPeEXZrkhvs1ycPeOQaupXMJESLMFhLElGT53oDEJ/86JYn0xvDmye8+enM9JvhYC
	 2Om88PymxvWulguS88sX4IjFB5CoyoRVptT3FwuTN6qngiQNYpYrHbXyTaHsu+xI6pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Cp0Yw8;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A34606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A34606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Cp0Yw8
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so19474235e9.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797427199; x=1798031999; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=;
        b=00Cp0Yw8j/jRKm4kJJePz2rKn99gFaTs3rNWVmJsAAKOqJwOBWBWaQobWcQJ/yBTr2
         0jF1mV2TuS9TXzkZzWrdJKKiKeW6zKlm2qLTDUqcQjjrIIes5HpnXK3UQ6WIQOG3kqWi
         IkjMa67ikd5Xr92WTsyE1sdqiFMoKRq33PGda5UQ2cdqxvm32u5stgqcI7iKEZhfvjfx
         cxkTaEVrWrsEj3MMmcjQbGi3NCsJUAbnICLO+RBJYFwrZYA5Ynsdt6H4TKwOrQ22R8Pt
         KrNijTY0Q2plalqv5jpqfx5Rpv0B+chrKxYKdymmxwM8UKldX4yPqiFSUaFlNz7u1Vuc
         VtsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427199; x=1798031999;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=;
        b=WdV+G/dgK8nxIj5brIWPy0J6Oc4WMOFNArSxIYgKBTQ6hXqpWQ/tOrZuLa6YSHZWkw
         XjsjOmPIM1ceg7lFVICsje1pI5HRtEzmz4FrOJEduW8wjy4aFokA1e2VJrOflyEkosJK
         7ngdkouo9JP9M7OJXgUXBR0bdH7KV48qAZ4rXYZkDawprbYXtjufAcA91FklQZbfq/xM
         pWOUaqrjZQOzc0oVPhsrVd6Qywy7c3sNcM6SeuTUqjseEMr3qqGTz4v1MfMjp6uzbfec
         SSLP6OxA/aSzeFZT4s/fWnrAd4YK77rvw3jL1CUCmYZKqcRuetOtJ04Zgyn+OX/Iydex
         whGw==
X-Forwarded-Encrypted: i=1; AL+hErEy2fMi4Zhzu0Xp8TcP+GJFtRrW0a5xb94QBrXI01yALbqJkc8h5DE+e1Jc/8SlBn9vCfUhGA4csRgN@vger.kernel.org
X-Gm-Message-State: AB4q+uERD8FDScv+7bwix49EILFrYGYPB7YTUs1Fqc3jo9EkmlqaDGhW
	Pp1GWeB67JIB6NFVpzT5Ekr2hZQ7wDxlmjUGx2xv6k4U1w+CrLS2x8NR
X-Gm-Gg: AZFdTZe4oh4CXnq5e0hrD9JC5eQff0UMYCIJbtShUO6mXqFfYNUvZHy84OQzq2kF1dk
	ff1qUdTV5dPW361HSJcbT3zO6T+DV48uBg1CMO0S40EowSQufukd04brcwqRF2iz134U/icrms0
	ILBwDZtVJlnS3WBd9UVojXDYQttlIxOxBUSKp5iVuu7AqVC6FjRZO0xBE/6Ltrw3PClh/sg4GRq
	DxWCINSrbU1G+NMye0aDsOZUpeje/DbNKPftFqCDjebwMEb/E7uFgy5DjzSKEPpukbKpP/qQ/FZ
	kAgYe3ovhnG6rB6yZkcSpKhjt6xsw2n/nxMcf8HVZjlh/A65bP721wFzewKgL+hjX189jY83956
	olMYyCxTtASqUBztaRfZRZ+49cuqLjfH7TNGoBhqgzEcKMb7qJscW9yLFrtoZWY4mxbDds87f6q
	3NNXcLLJvJ2iqE9sZ4eg3pYkottY8Mb7js6PEOoOgnxEm6SzkZwn6+0BwECKASNmOcMOSKmL7J9
	4G7oLxDhEpDkUjr6e6l2CxbyFBAyOhidCc1++6RJQOzSY1iYmb35rCAPWdn+4OmEAUmh/higa+L
	RxA6a8ZB4SpdyOBplXL1ixezY5tVgTVPPmpCBBqC1skB+MRRKOaUfu0jbZbBKi8GYKOCBjX/Ji7
	REb8AoMA0YWp15ji5Ic3WVFKfzgfRViJ00hdY+Q==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bd93a181b0mr41499835e9.11.1797427199062;
        Wed, 16 Dec 2026 05:19:59 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm56363635e9.2.2026.12.16.05.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:19:58 -0800 (PST)
Message-ID: <6b228ffe.8311a98b.14f5e6.9dff@mx.google.com>
X-Google-Original-Message-ID: <ayKP-pgG6rbisa6n@Ansuel-XPS.>
Date: Wed, 16 Dec 2026 14:19:54 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v2 2/2] net: airoha: npu: attach passive devfreq
 scaling
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
 <20261216063717.1771359-3-ansuelsmth@gmail.com>
 <ayKO32b5kfNxaWAM@lore-desk>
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
In-Reply-To: <ayKO32b5kfNxaWAM@lore-desk>

On Wed, Dec 16, 2026 at 02:15:11PM +0100, Lorenzo Bianconi wrote:
> > The NPU can scale to different operating state from idle to normal to
> > turbo. Attach a passive devfreq that will scale the NPU frequency with the
> > CPU with the use of OPP table and opp-required properties.
> > 
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > ---
> >  drivers/net/ethernet/airoha/airoha_npu.c  | 60 ++++++++++++++++++++++-
> >  include/linux/soc/airoha/airoha_offload.h |  3 ++
> >  2 files changed, 62 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
> > index 4d3195eb00f7..107b2ed61273 100644
> > --- a/drivers/net/ethernet/airoha/airoha_npu.c
> > +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> > @@ -12,6 +12,8 @@
> >  #include <linux/of_platform.h>
> >  #include <linux/of_reserved_mem.h>
> >  #include <linux/regmap.h>
> > +#include <linux/pm_opp.h>
> > +#include <linux/clk.h>
> >  
> >  #include "airoha_eth.h"
> >  
> > @@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)
> >  }
> >  EXPORT_SYMBOL_GPL(airoha_npu_put);
> >  
> > +static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	*freq = clk_get_rate(npu->clk);
> > +
> > +	return 0;
> > +}
> > +
> > +static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
> > +				     u32 flags)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	return clk_set_rate(npu->clk, *freq);
> > +}
> > +
> > +static int airoha_npu_devfreq_get_dev_status(struct device *dev,
> > +					     struct devfreq_dev_status *stat)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	stat->busy_time = 0;
> > +	stat->total_time = 0;
> > +	stat->current_frequency = clk_get_rate(npu->clk);
> > +
> > +	return 0;
> > +}
> > +
> > +static struct devfreq_dev_profile airoha_npu_devfreq_profile = {
> > +	.target = airoha_npu_devfreq_target,
> > +	.get_dev_status = airoha_npu_devfreq_get_dev_status,
> > +	.get_cur_freq = airoha_npu_devfreq_get_cur_freq
> > +};
> > +
> > +static int airoha_npu_devfreq_probe(struct device *dev)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +	struct devfreq *devfreq;
> > +	int ret;
> > +
> > +	npu->clk = devm_clk_get_optional_enabled(dev, NULL);
> > +	if (IS_ERR(npu->clk))
> > +		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n");
> > +
> > +	ret = devm_pm_opp_of_add_table(dev);
> 
> I guess this change is not backward compatible since the device probe will fail
> if the OPP table is not defined, right?
>

Yes you are right... The idea is that if clock is there then OPP should be
also there. Maybe I can update the DT patch and make it a required
property?

But still I think code should account this right? So -ENODEV should be
ignored and return early... 
 
> 
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
> > +
> > +	npu->gov_data.parent_type = CPUFREQ_PARENT_DEV;
> > +	devfreq = devm_devfreq_add_device(dev, &airoha_npu_devfreq_profile,
> > +					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
> > +
> > +	return PTR_ERR_OR_ZERO(devfreq);
> > +}
> > +
> >  static const struct airoha_npu_soc_data en7581_npu_soc_data = {
> >  	.fw_rv32 = {
> >  		.name = NPU_EN7581_FIRMWARE_RV32,
> > @@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
> >  
> >  	platform_set_drvdata(pdev, npu);
> >  
> > -	return 0;
> > +	return airoha_npu_devfreq_probe(dev);
> >  }
> >  
> >  static struct platform_driver airoha_npu_driver = {
> > diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/soc/airoha/airoha_offload.h
> > index 7589fccfeef6..ac776dc31487 100644
> > --- a/include/linux/soc/airoha/airoha_offload.h
> > +++ b/include/linux/soc/airoha/airoha_offload.h
> > @@ -6,6 +6,7 @@
> >  #ifndef AIROHA_OFFLOAD_H
> >  #define AIROHA_OFFLOAD_H
> >  
> > +#include <linux/devfreq.h>
> >  #include <linux/skbuff.h>
> >  #include <linux/spinlock.h>
> >  #include <linux/workqueue.h>
> > @@ -167,6 +168,8 @@ struct airoha_npu {
> >  #if (IS_BUILTIN(CONFIG_NET_AIROHA_NPU) || IS_MODULE(CONFIG_NET_AIROHA_NPU))
> >  	struct device *dev;
> >  	struct regmap *regmap;
> > +	struct clk *clk;
> > +	struct devfreq_passive_data gov_data;
> >  
> >  	struct airoha_npu_core {
> >  		struct airoha_npu *npu;
> > -- 
> > 2.55.0
> > 



-- 
	Ansuel
