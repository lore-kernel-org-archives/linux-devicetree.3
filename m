Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332800;
	b=I5JLKCzgDfy1Q+L5/5MyXiZEYehBxsyWNkS8yujf1cEZp3pGtOOLRXy/5Yx3+qwT/x4L
	 pqXGhZYDITqXdeot3a60A4VDPpwbeFdP+uc/Puyjyxg3FMec8DJRT2ArDUM/3OlNlDZ8i
	 2gk0nDGctJy79Ty5m2AGJ1S37IqnfOTq1Lx7eVPiZG4WWlz+CEp2r+TU6JmMhPscYdrRs
	 mT/yfcHYQCrCCnFCJ+wB9GXccoXWDqxQFlbH6pFd/Rl4FCPHASBzBWza6u5Kbw88YYtEg
	 bgDydx6GFnZ6RUUuqoi3eTSoVxKSlrjVnp4hF0o3u7e9fP1DgQeLq5gs7gkWV0vu7KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dXMLTOlHROhqI5ZwVX7+z4A4Myp2Nlx0wh+PqXcg7OY=;
	b=p4FdILgCdkRqZFnaUItA0tJFW8PRt098SI3rMCK4AyCPInGU1H6uyaRTojDeZ6ydg541
	 fXRAU1wl3BZuh0MMsDV53TPwe+pzmEVpJ5IsnFXkukjY6sLtzkAKH5N2a3d3uo54RHSyM
	 q+Dzi46YrkU+tUnlQM4sPJq9yFnGU/wFc0zj4Yz5NxKIemMSF4upnW7qKcPbp5+10N+Ap
	 BJoAfW2+GymN8SZa+VjjJ+2iBwLACuB/8gC3Ng3WAfzIAD187LNB3DcJG/T2Ua8SesanM
	 8PwjqB0S1RmpJ6owAtIrHbqOnvkDzuuMLgFLvnZIJcDoiJOBpxuV9V/7SYUTe2BTFTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nLnqrJSN;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C47E606A33B
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C47E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nLnqrJSN
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so3866885e9.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797332798; x=1797937598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dXMLTOlHROhqI5ZwVX7+z4A4Myp2Nlx0wh+PqXcg7OY=;
        b=nLnqrJSNI63DjXYOrSCgtlo0cf0f5MeZlh6L8ZIRPfsu3fEnWHzKKqki6c4uh4y7SW
         /w3it7TTmQot1KMEuS6cLDzFyYbkFTzmB6E2zRG64Y2lSSX5FzJfTMKrT9bLBAejlFSV
         cXv6Seuv4xfN+hNNYlWkM8Bjtyz2Vad1X47xO1GXR0UCrPBXgpajbbgUXV9zTVlLlWoL
         r4P3LAZsI+kxydB0tH+8zPBBRzXBW4k1p9o9wqeJ/CsKe/37fh8YJQ6/bqOFZCURRXy5
         AyPyN9Y2seyfPX5mbfY+EO66xeh24iyZ2T6E6wWjGlQorMbYEGGij0E43s3guG75zZDT
         LOhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332798; x=1797937598;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dXMLTOlHROhqI5ZwVX7+z4A4Myp2Nlx0wh+PqXcg7OY=;
        b=OTP56O3c9OyZN92OPKBTibtNVTzkDGDGrel4I8sA2UN9kqTAZJzLDnyrmSJ+s5A5il
         HPOh9d6+VprrL0vuP+tkCVffQanFyZUBYifBnYED/u5ogF5U1V1ski6Tgnsm6RfR+qVS
         Hpruos3UquSEUejQmpkwOae77856CGaMjWmWaJoF9mgr7mizXnYSHxrTedakdRBvy+ER
         uYmpFIvYhCuGAJ+UIyD9R39+uOO8vIsJQ9U073nJiqiSOmvmVhtb5O+ikBGtlVCfpzat
         9hhZiEoXNYOwXzH27g2Vpkwa37B8ARQYp4va8KnRW3Iyaom5uuFt9AIJqkThleYXOOCq
         H9WA==
X-Forwarded-Encrypted: i=1; AL+hErG9By/HNiRxEtXrr9Vs+teMddFOPLbM+0Qf1IKD3AuF0VcWWZpruvFC+wrE42zpWE+dDSQqPTFb6flh@vger.kernel.org
X-Gm-Message-State: AB4q+uHBg4KiG9DOddcEAp0Q4ZSWxDHThvl4SLgidGJJFg+m49YbFV6t
	e2T4WyaGpFe1PktehUbMRVYDIfv7m6gNXVzAXJwYaK21YsagLuOMDftTRa5Dyl2Z4l0=
X-Gm-Gg: AZFdTZcQ/NBtfWfFJIQK1qCz7ldzlg2Uz+OI5RAdwygbdZUtSMMV+24GxHOdKLdm2Ko
	jOHJ/raYHIdC77e5WCM2orUUQMwxyIuMmTrffySop6lxi/P85L/Os7kfBDxJCRIcoFHmhMb0go+
	2EYeWD49QyFCdhSrj4fPKY2b3+9FT9j4zz21jysB2OxRxlpzSZieOFVvCiPdmxDvNiqJP5ubwj0
	1EVfDqYCfSIXaR4rHvdVcU7bD+Uk1XSf6t1/e/c/UmmQ8dFtZNHZKdC66NgiFV4NGgj3UvERrQl
	rhtB+THctvd4oF/KtHsR1xglntTxbiHapBZyMtKCbJtQubdC8HzgQqujJDDMOp/L7f5ieZk98Zd
	TKrdTYnNn3hxPXpASZufzn00tbJXGKJ4pqZfxuvia7aBGn7+Pmq4A1vlMJItEWoU5Y8yvfseTLm
	i0miyTLmT6hTpqLTaaPvNHmPX48GeNfEYUt4GbjOCjI/21RLpuqyMVv2NR74z7WY7GT4lt+zRZY
	+x8POtT6x5LXg/SFBavxtYZioPeh8fwQOVlyRx3kqOA+oXi9vpbtSSiXcGtUfK55N2lBcXM1rhR
	76TbzAp2jfYR+7qiDUh7hoaNtd3CZYqNdA==
X-Received: by 2002:a05:600c:4686:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bd8248bc8fmr99987035e9.20.1797332797790;
        Tue, 15 Dec 2026 03:06:37 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc2144sm40395625e9.8.2026.12.15.03.06.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:06:37 -0800 (PST)
Message-ID: <9b870969-d68f-4be5-8cf0-0e2ca12a5413@linaro.org>
Date: Tue, 15 Dec 2026 11:06:36 +0000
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
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
To: Eric Chan <ericchancf@google.com>
Cc: Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>,
 coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Suzuki K Poulose <suzuki.poulose@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261211191316.1122535-3-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/12/2026 19:13, Eric Chan wrote:
> Add support for the Embedded Trace Streamer (ETS) configuration of the
> CoreSight Trace Memory Controller (TMC), identified by DEVID[7:6] = 0b11.
> 
> Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
> buffer; it formats incoming ATB trace data and streams it directly to an
> external output port (for example, a USB trace bridge). Currently
> __tmc_probe() rejects ETS devices with -EINVAL.
> 
> Register ETS as a CORESIGHT_DEV_SUBTYPE_SINK_PORT sink supporting sysfs
> mode:
> - Expose trigger_cntr and stop_on_flush via coresight_ets_groups,
>    omitting buffer_size.
> - Skip misc character device registration and RSZ reads because ETS has
>    no readable memory buffer.
> - Remove the stale ret = -ENOMEM initialization in __tmc_probe() so the
>    no-miscdev path returns 0 on success.
> - Add ETS enable/disable hardware operations in coresight-tmc-ets.c and
>    stop active ETS streams in tmc_shutdown().
> 
> Signed-off-by: Eric Chan <ericchancf@google.com>
> ---
>   .../testing/sysfs-bus-coresight-devices-tmc   |   3 +-
>   drivers/hwtracing/coresight/Makefile          |   2 +-
>   .../hwtracing/coresight/coresight-tmc-core.c  |  41 ++++-
>   .../hwtracing/coresight/coresight-tmc-ets.c   | 157 ++++++++++++++++++
>   drivers/hwtracing/coresight/coresight-tmc.h   |   4 +
>   5 files changed, 199 insertions(+), 8 deletions(-)
>   create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
> index 55e298b9c4a4..9b836877ebf6 100644
> --- a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
> +++ b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
> @@ -90,7 +90,8 @@ KernelVersion:	4.19
>   Contact:	Mathieu Poirier <mathieu.poirier@linaro.org>
>   Description:	(RW) Size of the trace buffer for TMC-ETR when used in SYSFS
>   		mode. Writable only for TMC-ETR configurations. The value
> -		should be aligned to the kernel pagesize.
> +		should be aligned to the kernel pagesize. Not available
> +		for TMC-ETS configurations.
>   
>   What:		/sys/bus/coresight/devices/<memory_map>.tmc/buf_modes_available
>   Date:		August 2023
> diff --git a/drivers/hwtracing/coresight/Makefile b/drivers/hwtracing/coresight/Makefile
> index ab16d06783a5..753f55e0bfc2 100644
> --- a/drivers/hwtracing/coresight/Makefile
> +++ b/drivers/hwtracing/coresight/Makefile
> @@ -31,7 +31,7 @@ coresight-y := coresight-core.o  coresight-etm-perf.o coresight-platform.o \
>   		coresight-syscfg-configfs.o coresight-trace-id.o
>   obj-$(CONFIG_CORESIGHT_LINK_AND_SINK_TMC) += coresight-tmc.o
>   coresight-tmc-y := coresight-tmc-core.o coresight-tmc-etf.o \
> -		      coresight-tmc-etr.o
> +		      coresight-tmc-etr.o coresight-tmc-ets.o
>   obj-$(CONFIG_CORESIGHT_SINK_TPIU) += coresight-tpiu.o
>   obj-$(CONFIG_CORESIGHT_SINK_ETBV10) += coresight-etb10.o
>   obj-$(CONFIG_CORESIGHT_LINKS_AND_SINKS) += coresight-funnel.o \
> diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
> index 2e67e4a6d963..f46705c07f9c 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-core.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
> @@ -293,9 +293,9 @@ static ssize_t tmc_get_sysfs_trace(struct tmc_drvdata *drvdata, loff_t pos, size
>   		return tmc_etb_get_sysfs_trace(drvdata, pos, len, bufpp);
>   	case TMC_CONFIG_TYPE_ETR:
>   		return tmc_etr_get_sysfs_trace(drvdata, pos, len, bufpp);
> +	default:
> +		return -EINVAL;
>   	}
> -
> -	return -EINVAL;
>   }
>   
>   static ssize_t tmc_read(struct file *file, char __user *data, size_t len,
> @@ -565,10 +565,20 @@ static struct attribute *coresight_tmc_attrs[] = {
>   	NULL,
>   };
>   
> +static struct attribute *coresight_tmc_ets_attrs[] = {
> +	&dev_attr_trigger_cntr.attr,
> +	&dev_attr_stop_on_flush.attr,
> +	NULL,
> +};
> +
>   static const struct attribute_group coresight_tmc_group = {
>   	.attrs = coresight_tmc_attrs,
>   };
>   
> +static const struct attribute_group coresight_tmc_ets_group = {
> +	.attrs = coresight_tmc_ets_attrs,
> +};
> +
>   static const struct attribute_group coresight_tmc_mgmt_group = {
>   	.attrs = coresight_tmc_mgmt_attrs,
>   	.name = "mgmt",
> @@ -587,6 +597,12 @@ static const struct attribute_group *coresight_etr_groups[] = {
>   	NULL,
>   };
>   
> +static const struct attribute_group *coresight_ets_groups[] = {
> +	&coresight_tmc_ets_group,
> +	&coresight_tmc_mgmt_group,
> +	NULL,
> +};
> +
>   static bool tmc_etr_can_use_sg(struct device *dev)
>   {
>   	int ret;
> @@ -784,8 +800,6 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   	if (ret)
>   		return ret;
>   
> -	ret = -ENOMEM;
> -
>   	/* Validity for the resource is already checked by the AMBA core */
>   	base = devm_ioremap_resource(dev, res);
>   	if (IS_ERR(base)) {
> @@ -808,7 +822,8 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR) {
>   		drvdata->size = tmc_etr_get_default_buffer_size(dev);
>   		drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
> -	} else {
> +	} else if (drvdata->config_type == TMC_CONFIG_TYPE_ETB ||
> +		   drvdata->config_type == TMC_CONFIG_TYPE_ETF) {
>   		drvdata->size = readl_relaxed(drvdata->base + TMC_RSZ) * 4;
>   	}
>   
> @@ -844,6 +859,13 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   		desc.ops = &tmc_etf_cs_ops;
>   		dev_list = "tmc_etf";
>   		break;
> +	case TMC_CONFIG_TYPE_ETS:
> +		desc.groups = coresight_ets_groups;
> +		desc.type = CORESIGHT_DEV_TYPE_SINK;
> +		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_PORT;
> +		desc.ops = &tmc_ets_cs_ops;
> +		dev_list = "tmc_ets";
> +		break;
>   	default:
>   		pr_err("%s: Unsupported TMC config\n", desc.name);
>   		ret = -EINVAL;
> @@ -871,6 +893,10 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   		goto out;
>   	}
>   
> +	/* ETS has no readable memory buffer, so skip miscdev registration */
> +	if (drvdata->config_type == TMC_CONFIG_TYPE_ETS)
> +		goto out;
> +
>   	drvdata->miscdev.name = desc.name;
>   	drvdata->miscdev.minor = MISC_DYNAMIC_MINOR;
>   	drvdata->miscdev.fops = &tmc_fops;
> @@ -910,6 +936,8 @@ static void tmc_shutdown(struct amba_device *adev)
>   
>   	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR)
>   		tmc_etr_disable_hw(drvdata);
> +	else if (drvdata->config_type == TMC_CONFIG_TYPE_ETS)
> +		tmc_ets_disable_hw(drvdata);
>   
>   	/*
>   	 * We do not care about coresight unregister here unlike remove
> @@ -929,7 +957,8 @@ static void __tmc_remove(struct device *dev)
>   	 * etb fops in this case, device is there until last file
>   	 * handler to this device is closed.
>   	 */
> -	misc_deregister(&drvdata->miscdev);
> +	if (drvdata->miscdev.fops)
> +		misc_deregister(&drvdata->miscdev);
>   	if (drvdata->crashdev.fops)
>   		misc_deregister(&drvdata->crashdev);
>   	coresight_unregister(drvdata->csdev);
> diff --git a/drivers/hwtracing/coresight/coresight-tmc-ets.c b/drivers/hwtracing/coresight/coresight-tmc-ets.c
> new file mode 100644
> index 000000000000..8467fdb8f8cb
> --- /dev/null
> +++ b/drivers/hwtracing/coresight/coresight-tmc-ets.c
> @@ -0,0 +1,157 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (C) 2026 Google LLC
> + * Author: Eric Chan <ericchancf@google.com>
> + */
> +
> +#include <linux/coresight.h>
> +#include <linux/device.h>
> +#include <linux/io.h>
> +#include <linux/spinlock.h>
> +#include <linux/types.h>
> +
> +#include "coresight-priv.h"
> +#include "coresight-tmc.h"
> +
> +static int __tmc_ets_enable_hw(struct tmc_drvdata *drvdata)
> +{
> +	int rc = 0;
> +	u32 ffcr;
> +
> +	CS_UNLOCK(drvdata->base);
> +
> +	/* Wait for TMCSReady bit to be set */
> +	rc = tmc_wait_for_tmcready(drvdata);
> +	if (rc) {
> +		dev_err(&drvdata->csdev->dev,
> +			"Failed to enable: TMC not ready\n");
> +		CS_LOCK(drvdata->base);
> +		return rc;
> +	}
> +
> +	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI | TMC_FFCR_FON_FLIN |
> +		TMC_FFCR_FON_TRIG_EVT | TMC_FFCR_TRIGON_TRIGIN;
> +	if (drvdata->stop_on_flush)
> +		ffcr |= TMC_FFCR_STOP_ON_FLUSH;
> +	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
> +
> +	writel_relaxed(drvdata->trigger_cntr, drvdata->base + TMC_TRG);
> +	tmc_enable_hw(drvdata);
> +
> +	CS_LOCK(drvdata->base);
> +	return rc;

Can we extract out a function for this into tmc-core? There are 3 copies 
now of the same thing at the end of every device's enable function.

> +}
> +
> +static int tmc_ets_enable_hw(struct tmc_drvdata *drvdata)
> +{
> +	int rc = coresight_claim_device(drvdata->csdev);
> +
> +	if (rc)
> +		return rc;
> +
> +	rc = __tmc_ets_enable_hw(drvdata);
> +	if (rc)
> +		coresight_disclaim_device(drvdata->csdev);
> +
> +	return rc;
> +}
> +
> +static void __tmc_ets_disable_hw(struct tmc_drvdata *drvdata)
> +{
> +	CS_UNLOCK(drvdata->base);
> +
> +	tmc_flush_and_stop(drvdata);
> +
> +	tmc_disable_hw(drvdata);
> +
> +	CS_LOCK(drvdata->base);
> +}
> +
> +void tmc_ets_disable_hw(struct tmc_drvdata *drvdata)
> +{
> +	__tmc_ets_disable_hw(drvdata);
> +	coresight_disclaim_device(drvdata->csdev);
> +}


> +
> +static int tmc_enable_ets_sink_sysfs(struct coresight_device *csdev)
> +{
> +	int ret = 0;
> +	unsigned long flags;
> +	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
> +
> +	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
> +
> +	/*
> +	 * In sysFS mode we can have multiple writers per sink. Since this
> +	 * sink is already enabled, the HW need not be touched.
> +	 */
> +	if (coresight_get_mode(csdev) == CS_MODE_SYSFS) {
> +		csdev->refcnt++;
> +		goto out;
> +	}
> +
> +	ret = tmc_ets_enable_hw(drvdata);
> +	if (!ret) {
> +		coresight_set_mode(csdev, CS_MODE_SYSFS);
> +		csdev->refcnt++;
> +	}
> +out:
> +	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);

Minor nit, but you can use the new guard() thing and avoid the goto and 
unlock.

> +
> +	return ret;
> +}
> +
> +static int tmc_enable_ets_sink(struct coresight_device *csdev,
> +			       enum cs_mode mode,
> +			       struct coresight_path *path)
> +{
> +	int ret;
> +
> +	switch (mode) {
> +	case CS_MODE_SYSFS:
> +		ret = tmc_enable_ets_sink_sysfs(csdev);
> +		break;
> +	default:
> +		ret = -EINVAL;
> +		break;
> +	}
> +
> +	if (ret)
> +		return ret;
> +
> +	dev_dbg(&csdev->dev, "TMC-ETS enabled\n");
> +	return 0;
> +}
> +
> +static int tmc_disable_ets_sink(struct coresight_device *csdev)
> +{
> +	unsigned long flags;
> +	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
> +
> +	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
> +
> +	csdev->refcnt--;
> +	if (csdev->refcnt) {
> +		raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);

Ditto. The rest LGTM though.

> +		return -EBUSY;
> +	}
> +
> +	/* Complain if we (somehow) got out of sync */
> +	WARN_ON_ONCE(coresight_get_mode(csdev) == CS_MODE_DISABLED);
> +	tmc_ets_disable_hw(drvdata);
> +	coresight_set_mode(csdev, CS_MODE_DISABLED);
> +
> +	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
> +
> +	dev_dbg(&csdev->dev, "TMC-ETS disabled\n");
> +	return 0;
> +}
> +
> +static const struct coresight_ops_sink tmc_ets_sink_ops = {
> +	.enable		= tmc_enable_ets_sink,
> +	.disable	= tmc_disable_ets_sink,
> +};
> +
> +const struct coresight_ops tmc_ets_cs_ops = {
> +	.sink_ops	= &tmc_ets_sink_ops,
> +};
> diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
> index 319a354ede9f..795efaff5251 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc.h
> +++ b/drivers/hwtracing/coresight/coresight-tmc.h
> @@ -105,6 +105,7 @@ enum tmc_config_type {
>   	TMC_CONFIG_TYPE_ETB,
>   	TMC_CONFIG_TYPE_ETR,
>   	TMC_CONFIG_TYPE_ETF,
> +	TMC_CONFIG_TYPE_ETS,
>   };
>   
>   enum tmc_mode {
> @@ -342,6 +343,9 @@ extern const struct coresight_ops tmc_etr_cs_ops;
>   ssize_t tmc_etr_get_sysfs_trace(struct tmc_drvdata *drvdata,
>   				loff_t pos, size_t len, char **bufpp);
>   
> +/* ETS functions */
> +void tmc_ets_disable_hw(struct tmc_drvdata *drvdata);
> +extern const struct coresight_ops tmc_ets_cs_ops;
>   
>   #define TMC_REG_PAIR(name, lo_off, hi_off)				\
>   static inline u64							\

