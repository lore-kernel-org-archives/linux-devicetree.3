Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149370;
	b=CBMzBUO2yZJIJRxbsIJchHNPVJMV4VG6p6VedlUNmFCQglnzLeIH4SFOelD79U0V85sg
	 Okd3WO2QO7fAEmkWc/xWXnfaQ1l0Hs0x62DV3blsF90Uwj9oFzbZkzPHpLiKDEvB3fQap
	 lUvb7UH9Pehev1cP2qH5kivyVbqm4wtVeiXrDooQt8Y3ReaeJYkFrwUHz8yWouSKr0Vz2
	 QSjjPyjOS3pIwTZF+bCuaSmiRNsaOPoqcbeycp1mn4blKPZgf4WhE91U86YeUXM8mfCpT
	 X8wcd0oi2yoVKkZejWoDjFQZTRDjlaqtOuX88Qd9aRF9W3NhvtNq8DT6V6H0H2JAUuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Ar8Y2hhH7n6TRogEZFqw0Whr4Y0maRHj6WteCnd0tk=;
	b=LQhf4n0DRou320OELo7VT9m6tOcWw2gRoMJvASTN22Zw9t9gHkCbykWGVdDkbBKruYxE
	 FMCsZskKWElrnu2VhTX2LMEPIhbSdGSNSAPcAyWq5LuUG6PF2fK1WrsMENuN0l7jaH/P2
	 Pb6B26lFBqy6gcDI/BUpj1uukLRvxSQBR39GLQM1+5CDHRkmi3eJ9rcLUmlsxODbO/uP3
	 73sMzMe0bc2MfBnimVS9PjR3dmU6CYuWCNvZNdK1M6Bi2uhEiaCFT9s1kJhffGwSQPW8Q
	 eqGwYFn75IPEmGVZCZ+bT7WTZPZq8oP2sJbYbAoKeoZWNeiKrmyUVAC67PNvT5ag4Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=w1IZGSlH;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E333606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 18:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E333606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=w1IZGSlH
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-46556b9e02cso8943482fac.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 10:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796149368; x=1796754168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Ar8Y2hhH7n6TRogEZFqw0Whr4Y0maRHj6WteCnd0tk=;
        b=w1IZGSlHgJP1OPGX595HpJ2e+Atsz0IAS70hXHXqlwfAKkG4adC6FP6mXh2SPp5Ju7
         fYso8qhrSZeRxyfbfKC5jShFaZl1ymVhWVQ3VNkjblAYCedi0gDdDezBREI42lfwOJ7n
         4HV+mtefa1oZ1BjFRSUKFE+Kr5Id7GuUb97Bao1Qnj+f8UN6BFhPSEMbH7Enpjp9+Mlr
         qkMBlMYdIFgw//74+q6QH6koj2F8Pdj0G3BiwBt6e8GtR9gWoWBF14G1Pkn+8TzvKd53
         bZpKVKeiV1fI+TWILjNMgRuQyNeOtDoHsspVxI8JM7w9THjEP8Fu8MhsvDywPA3AiR2u
         TM2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149368; x=1796754168;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Ar8Y2hhH7n6TRogEZFqw0Whr4Y0maRHj6WteCnd0tk=;
        b=xyJN32ejLHj8o095NZa5fzjcedhe5KJpG65Igu5hNTnsFvqKrfN4FOX/x2lbxp8fPg
         xfZ0O9Fc1dhD2Wo2hirwdM0qFiFv7/gmvXdPXdjlgCYdDeovuUhy7XlkTXdH883c+GLr
         Zntqe0dXTDtk0cKGSFExp+7uJWnZl94px2pvMrbZVExcZgXxO+dz9QCOfzWcpWu7kASN
         NKrOvzgkhV+eqdaSWk65LarNaY9EJEYIPX0OKdLTeSVthJFXDOQrH6rq3t9bO8iMzFk5
         PFvvGB4BmmmzYW76hVl/trWIDbc1R0TdyiRaxKZQkHFfyhJir3DaHYFMNiBQ9RkXT5sS
         X/Dg==
X-Forwarded-Encrypted: i=1; AL+hErHrp4e7k0oT0QXWC24BBMCC47yKDEuvBJkl2iz0t/sYaAUj8P8/MdKpxiXAqn7X2rcjFI76qas/ZQMc@vger.kernel.org
X-Gm-Message-State: APuU4Z8masSLRfcE+7ZHNjP9sTDVk3dIRHmzFoLxxMiw+3xv5X8W5qRw
	cQMpTfHKQAWAf5vEqVfWWgJPbrvShI91ur1ysR2BfQnuKVE6q1Y+RcNbOTduwjS2Q7Q=
X-Gm-Gg: AZFdTZfYqgHrdLSlBYyyC1HXVFKPxsxY2ckCyfKtwMR4iZXHZRiIuQ7oegUg8PKm8CD
	jOr8r2MvTm2yZFPByOsjc2A1iHbBgxQfJbambUhdQTCFwFY7cnv3t+oM8YDnYIRSy/5ARD+/mPV
	MLf197nOsghuhMTPgQT8msfGsPsTtHFcx+EEDXuSA1o03a18oG7Y2JHnQoYWQDw2MVdL0+BbQgF
	rkf0f5aWhW91DNyVQ6SkS/2tizLn9TWyhKnTO2GfNx8SHDd8zfW7zV5x4xXyl45N6rrR8yyS/SR
	re6jH68ogP891o7vsEcXNrMu8/yJ8iVlseppc9jlmqXTrt3f6DM8tqYVrpe0LpgyWO6L3Nda6Xs
	fd1NAFHxAUG1Vr7eUaNQZFHjHpl/pRzzdtwacsdMW12tdnzNO3ngsXli9vk51qbvPdqm7BEcuPl
	bMy0WGjI91/FO98D93Jy3AG1bSs9nTusDmeMYFUGY4oPzkqn0wDP/pfJODTmjCha3uViddvR8b6
	BAjTMLkSbVa1L0wC+ZFxvNJPdHuD04Sws7ZfwWdFssdVQNk6OK49o5WlrNH93HjAXv8cIMYZnQq
	sWckHEvZbzjaSlJBxH8Htr6YyFdnsKo=
X-Received: by 2002:a05:6808:250f:b0:564:57c3:2b28 with SMTP id 5614622812f47-57a095fcf70mr28618633b6e.8.1796149368549;
        Tue, 01 Dec 2026 10:22:48 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35655a5bsm28434673b6e.13.2026.12.01.10.22.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:22:48 -0800 (PST)
Message-ID: <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
Date: Tue, 1 Dec 2026 12:22:47 -0600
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
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <sashiko-outbox-243673@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-243673@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 10:21 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] clk: tc9564: conflicting OF clock providers registered on
>    same DT node
> - [Medium] clk: tc9564: premature kfree() of reset_aux outside
>    reset_dev_release()
> - [Medium] clk: tc9564: missing select AUXILIARY_BUS in Kconfig for
>    COMMON_CLK_TC9564
> - [Low] clk: tc9564: hardcoded adev->id in devm_reset_setup() breaks
>    multi-instance
> - [Low] clk: tc9564: unused lock field, write-only gate_data, and reset
>    header
> --

Summary of what's explained further below is that all of
these are legitimate issues that I will address in the
next version of the series.  The first one will take a
little more work to resolve.

					-Alex

> commit 36b5909afe8d085c12caff8d18e2b1828c4c5a70
> Author: Alex Elder <elder@kernel.org>
> 
> clk: toshiba: introduce a TC9564 clock driver
> 
> This commit adds a platform driver for the Toshiba TC9564 SoC clock
> controller and registers an auxiliary device for the SoC reset controller.
> 
>> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
>> index 6bfa2c8fffe1b..a3d89c55f17a5 100644
>> --- a/drivers/clk/Kconfig
>> +++ b/drivers/clk/Kconfig
>> @@ -185,6 +185,14 @@ config COMMON_CLK_CDCE706
>>   	help
>>   	  This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
>>   
>> +config COMMON_CLK_TC9564
>> +	tristate "Toshiba TC9564 clock support"
>> +	help
>> +	  This enables support for the clock controller embedded in the
>> +	  Toshiba TC9564 SoC.  It is also required to support the embedded
>> +	  reset device, which is represented as an auxiliary device created
>> +	  by the clock controller driver.
> 
> [Severity: Medium]
> Should COMMON_CLK_TC9564 select AUXILIARY_BUS?  devm_reset_setup() calls
> auxiliary_device_init() and auxiliary_device_add(), which are only built
> when CONFIG_AUXILIARY_BUS is enabled, so linking fails with undefined
> references when no other enabled driver selects AUXILIARY_BUS.

This is correct.  COMMON_CLK_TC9564 needs to select AUXILIARY_BUS
for exactly this reason.

I ran COMPILE_TEST builds on a bunch of architectures, but never
saw this problem.  It looks like this already gets enabled on all
the architectures that allow this to build (arm64, arm, riscv,
loongarch, arc, mips).

Anyway, I will add this select statement for version 5.

>> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
>> new file mode 100644
>> index 0000000000000..ec72a0207fd87
>> --- /dev/null
>> +++ b/drivers/clk/clk-tc9564.c
>> @@ -0,0 +1,401 @@
> [ ... ]
>> +#include <linux/platform_device.h>
>> +#include <linux/reset-controller.h>
>> +#include <linux/slab.h>
> [ ... ]
>> +struct tc9564_clock {
>> +	void __iomem *ioaddr;	/* Mapped clock/reset registers */
>> +	spinlock_t lock;	/* Protects reset register updates */
>> +	struct clk_hw *pll_hw;
>> +	struct clk_hw_onecell_data *fixed_data;
>> +	struct clk_hw_onecell_data *gate_data;
>> +};
> 
> [Severity: Low]
> This isn't a bug, but <linux/reset-controller.h> and clock->lock appear to
> be unused leftovers from splitting out the reset driver, and
> clock->gate_data is only written in gate_clock_setup() and never read.

Yes the lock and reset-controller include were detritus that
should have been removed when the reset driver was separated
into its own file.  I'll fix this.

It's also true that there's no need to store the gate_data
pointer.  It gets cleaned up by devm_of_clk_release_provider()
and we don't need it once the provider is added.  I will drop
this field from this structure.

> 
> [ ... ]
> 
>> +/* Initialize the PLL (parent is the input oscillator); called from probe */
>> +static int pll_setup(struct device *dev)
>> +{
>> +	const char *name __free(kfree) = clock_name_alloc(dev, "pll");
>> +	struct tc9564_clock *clock = dev_get_drvdata(dev);
>> +	struct clk_hw *hw;
>> +	int ret;
>> +
>> +	if (!name)
>> +		return -ENOMEM;
>> +
>> +	hw = devm_clk_hw_register_fixed_factor_index(dev, name, 0, 0, 50, 1);
>> +	if (IS_ERR(hw))
>> +		return dev_err_probe(dev, PTR_ERR(hw),
>> +				     "failed to register pll\n");
>> +
>> +	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, hw);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret, "failed to add pll provider\n");
>> +
>> +	clock->pll_hw = hw;
>> +
>> +	return 0;
>> +}
>> +
>> +/* Initialize the fixed rate clocks (PLL is parent); called from probe */
>> +static int fixed_clock_setup(struct device *dev)
>> +{
> [ ... ]
>> +	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
>> +					  fixed_data);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret,
>> +				     "failed to add fixed clock provider\n");
>> +
>> +	clock->fixed_data = fixed_data;
>> +
>> +	return 0;
>> +}
>> +
>> +/* Initialize the gate clocks; called from probe */
>> +static int gate_clock_setup(struct device *dev)
>> +{
> [ ... ]
>> +	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
>> +					  gate_data);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret,
>> +				     "failed to add gate clock provider\n");
>> +
>> +	clock->gate_data = gate_data;
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Should only gate_clock_setup() call devm_of_clk_add_hw_provider()?
> 
> Calling devm_of_clk_add_hw_provider() in pll_setup(), fixed_clock_setup(),
> and gate_clock_setup() registers three OF clock providers on the same
> dev->of_node.  Because the PLL and fixed-factor clocks are wired as
> internal parents via clk_hw pointers and the DT binding only exports the
> gate clocks, the extra providers mark the DT node initialized and run
> of_clk_set_defaults() before the gate clocks exist.  Also, in
> of_clk_get_hw_from_clkspec(), any out-of-range clock index falls through
> gate_data and fixed_data to of_clk_hw_simple_get(), returning pll_hw
> instead of -EINVAL.

OK this was something I obviously didn't understand.  I followed
the suggestion of setting up multiple hardware providers on the
same device, and now Jerome's "That would means have a 2 cells
controller" makes a little more sense to me.

I'm going to have to look further into this and reconsider how
to implement these different types of clocks.

>> +
>> +
>> +static void reset_dev_release(struct device *dev)
>> +{
>> +	of_node_put(dev->of_node);
>> +}
>> +
>> +static struct reset_aux *adev_to_reset_aux(struct auxiliary_device *adev)
>> +{
>> +	return container_of(adev, struct reset_aux, adev);
>> +}
>> +
>> +static void reset_adev_remove(void *data)
>> +{
>> +	struct auxiliary_device *adev = data;
>> +
>> +	auxiliary_device_delete(adev);
>> +	auxiliary_device_uninit(adev);
>> +	kfree(adev_to_reset_aux(adev));
>> +}
>> +
>> +/* Create the TC9564 reset auxiliary device */
>> +static int devm_reset_setup(struct device *dev)
>> +{
>> +	struct tc9564_clock *clock = dev_get_drvdata(dev);
>> +	struct tc9564_aux_data *aux_data;
>> +	struct auxiliary_device *adev;
>> +	struct reset_aux *reset_aux;
>> +	int ret;
>> +
>> +	reset_aux = kzalloc_obj(*reset_aux);
>> +	if (!reset_aux)
>> +		return -ENOMEM;
>> +	adev = &reset_aux->adev;
>> +
>> +	aux_data = &reset_aux->aux_data;
>> +	aux_data->reg = clock->ioaddr;
>> +
>> +	adev->id = 0;
>> +	adev->name = TC9564_RESET_DEV_NAME;
> 
> [Severity: Low]
> Will hardcoding adev->id = 0 fail when a system has more than one TC9564
> instance?  A second instance registers the same
> "clk_tc9564.tc9564-reset.0" name on the auxiliary bus and fails in
> auxiliary_device_add() with -EEXIST.

I mistakenly thought that this would be unique, because
each TC9564 instance would have a distinct clock device.

I'll add an IDA to assign a unique ID value for each
created reset device.

> 
>> +	adev->dev.parent = dev;
>> +	adev->dev.platform_data = aux_data;
>> +	adev->dev.release = reset_dev_release;
>> +	device_set_of_node_from_dev(&adev->dev, dev);
>> +
>> +	ret = auxiliary_device_init(adev);
>> +	if (ret) {
>> +		of_node_put(adev->dev.of_node);
>> +		kfree(reset_aux);
>> +		return ret;
>> +	}
>> +
>> +	ret = auxiliary_device_add(adev);
>> +	if (ret) {
>> +		auxiliary_device_uninit(adev);
>> +		kfree(reset_aux);
>> +
>> +		return ret;
>> +	}
> 
> [Severity: Medium]
> Can freeing reset_aux right after auxiliary_device_uninit(adev) in
> devm_reset_setup() and reset_adev_remove() cause a use-after-free on
> adev->dev?
> 
> Once auxiliary_device_init() succeeds, adev->dev is a reference-counted
> device whose memory must be freed in its release callback.  If another
> reference to adev->dev is still held when auxiliary_device_uninit() calls
> put_device() (or when CONFIG_DEBUG_KOBJECT_RELEASE delays release),
> kfree() frees reset_aux before reset_dev_release() runs.  Moving
> kfree(adev_to_reset_aux(to_auxiliary_dev(dev))) into reset_dev_release()
> and dropping the kfree() calls after auxiliary_device_uninit() avoids this.
The adev pointer refers to a part of the reset_aux structure
(which also contains data not touched after the auxiliary driver
probes).  The lifetime of the reset_aux structure is therefore
the same as the lifetime of the auxiliary device.

The auxiliary device structure won't be touched again once
its release callback has been called, so the device lifetime
ends after that.  That means the reset_aux lifetime should
end at that point as well.

The comments above auxiliary_device_init() explain that
memory cleanup is expected to be handled in the release
callback.

So this is a correct observation, and the fix will be:
- Do not call kfree(reset_aux) here.
- Do not call that kfree() in reset_adev_remove()
- Instead have reset_dev_release() call that kfree().
