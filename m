Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482851;
	b=Cfw4tbgpdZd1l1A1jIugpLNaE2vcSQKVjvzCA/lE0CxV43hpB6mbOSW9dmH0H71o6GB0
	 sd0Q4W4UpeoM1lOoSXzEr6aEBoL4N/GhrhtMa2T+e11ELBBHQKygoMfqbZQo/QLaZx3pw
	 exfrGk4yq8xQ14ZkeOnMOEXvJkQHMF+PtLF+mNw1GNFdHi28qN35V85uLVaWv4FZOFNr8
	 K9B3xbDt4eLutwK2Xi5az2VcWH0wijtt7e4XmxJQR9L1km6omOpUa0jSamMHnTuCGOl9i
	 T9op/Pb4PbpThO2SAXbx+swBn48BfE3QHR2d/fDzhdstR+ENy4nX/gBERCp6lGv44Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8R3jjxupx5dQDylhgsWSkoFRXyLPHxdqUSZ71k81PKU=;
	b=hXn6FX0Um5Hzeme0/KPO87jX9PKWXgEcddEOl8cha6Vl90AvPBLDZzhTmW++2MRsZE8v
	 QJhiVpoRz55KHYLEJCgqZBayxm87rBQCEHm5VgNcG2Ed4+1oa7erIev7UfT7xNWr+WJRb
	 gjUyG5UN5e54kOm4TD3uHh2gbIYVJxr+D7+rBaFOKD1gicLkQkRPzGU6Fy8r+yJCpB1xG
	 3hugea/Dx2CRm2sPRPhfxQCyAECPV0qm60PWXE99771t9JGxfs8ej6oaHPXtKTRliWITY
	 D0UbFPSVrb/lTDBRP/DTV+tEXHukuAfAnrZ63CgO/psFeGhIiuil1i444NKbPG8OsTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WrqhxBKM;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A19F606A336
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 15:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A19F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WrqhxBKM
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5545be0390so13300066b.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 07:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796482850; x=1797087650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8R3jjxupx5dQDylhgsWSkoFRXyLPHxdqUSZ71k81PKU=;
        b=WrqhxBKMMrSgiPIeqJRsUAQcRfU/Xnnh2mgNFfDr6FC+8/yISSvoB8vjI4SkvvHI8t
         wuR15/oOWZP+n6/hoJfx1DCYpeJDG6rvehiNnu2vp62hhDHnRUNh2fje9n3xfpbbrOeu
         033VIg6z0cSHUtNK45j0Msk4FHPzSC7+Tv/hic9pt9N3YlX0kHVMcaOKocEwobbUIJte
         cE4j76lEseXRKBY6xXe0BIAl7ApQIJz2e/51DG9v4bN9lMAxDy5Fd1KeczDXiC5pGSZz
         jUKurUff9SadDkKvnmqMQ8J7f6g7hG9B12+q475lkurvdUtM7xM3Jjwo9YprtBTmO+ej
         77AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796482850; x=1797087650;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8R3jjxupx5dQDylhgsWSkoFRXyLPHxdqUSZ71k81PKU=;
        b=MRuSO0c0XQ62vWTwpgE+D31ggBS2NJlYf1uZHCIqHUAhrT3/sKVHnoWXbcFM1p4HZl
         LycDsAxXlxUT0Yej/JioILYydFwz5gDp/YxY+WNLfAU3OvNyLvcWBYf97RDnWt7HNdd9
         qVkg8geDHUug06zBY1tdErmZk9wwhjnwxaTHETDAhWGUieI91vvM2FULc5XsNSxr3GQw
         pTm/Rp1hTSuAySkEPkmIgQl1tyntwFc8egL/HycqFOrXwS6tqBuu3KJ3xZSUJtcpsyhu
         p1vTUXeWViaRL4qZHYnKBmrsJTmXuWgaSSvHf5GUnMh0KtdGz8WZNE2+zSFKrhvCJqfz
         iTAQ==
X-Forwarded-Encrypted: i=1; AL+hErEBnpTI3JoYiXUAcITXNTs2R3PyGlt08QbOO9X/Sb1t62zJ4gtaZwpVIRspgDjN/OamDsj51X82s6Se@vger.kernel.org
X-Gm-Message-State: AB4q+uGIeUcHdDpXeg3N+XCid9LToWeixmO9mtecsOgtocwgy1hfSD3n
	z9vri9N65AdZox1+vFALS9hxpiGe8uB+QAvjhgAfdGrMR0h5uXzdbntWS8ZI3X4pww==
X-Gm-Gg: AZFdTZcdjoIE3c2m9mKMpDMc2DADpRtROIoeCikYHZQwOGMlrvWCBus+vFJz7i1tPF/
	aX8/Yd2HYLPjAXrf3YcoAqxXWURpfdi9f3stkObQb03m6cFWZoL4ZkE27pTx51T7Zd1v/yUirN3
	qReLtR1Id8WiU7N2KnaxTUx4tcrjMbvKXfVLdzUCE4zOVJZ0PYcRheEI2iWlMgDzb33wXrMuKPs
	KSxDTWU0DD7/gR1AP4lErIHPoGlkQudHzq/jXL5Q96UExJVH3RZdHc8KLLZwS4EHgkcXt9dZtLg
	h6bHmvVvpwp0RjudSFuPJfUU3bKZhklsQTb2U63C27kMriFV7hLfltE+gp4KFRSitE1QtST9fTu
	E5TmaIK8fZvBntz9bfdWbxwbjY7DCDGEqBQ/4ZNasiGo9XzPj/PxGslzc1hcx/IMatUFKKyjYYp
	F8NSG8UK586qBd4ZxuF+a8gAf1uDh3R0UZ0QUajwP1f5b1AzZQaAp06oJF+pUI1K09FsCZPXp8u
	dJpz2WLPrOMNi9YMnLNMhHoxY+PxYfQNPIcWnUQ3+vpChJdnqFK5S3YYi3gposiZ+HWS9wZ9q3+
	wKHaEl0FT/rohNsMljF6NXuYANP+fQaSkSzjy8r6xGUaoz7Us9vMyOMT0CcrQCa6EPKYbulv9St
	J1pq73GdrAbmfeCq+vglit2zuezGHvWZRjLkrB8lVKk4gxnU0Bpi4OMujncsvDxNmE+kfVg8NwZ
	ot18ikLisQQb3FsM1zVee0UT2LuqJYsV+91IEpwyb/NqZia8ceeceiiQXps2xmlamlJEAv3RhA7
	GOrwV6+QbH+g9sVMAMECCJFwluJnbiOPrtAhDRvrHxJ5m5eNoQTcWJEUxwsfNPKKF30gywDQF0o
	3hNz6oNxjmaD7ZFJ2D3U+GSH2sOxlSZQiRfl+03k8rFf2PVlcWCy5RlmAaDl0NE=
X-Received: by 2002:a17:906:9f8a:b0:c4d:31cd:9dec with SMTP id a640c23a62f3a-c526246ae20mr328645666b.30.1796482849852;
        Sat, 05 Dec 2026 07:00:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513575.dip0.t-ipconnect.de. [217.81.53.117])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3805a6sm252900266b.28.2026.12.05.07.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:00:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: robimarko@gmail.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	konrad.dybcio@linaro.org
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
Date: Sat,  5 Dec 2026 16:00:47 +0100
Message-ID: <20261205140000.cpr4-unbind.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201213534.343361-3-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-3-robimarko@gmail.com>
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
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 10:34:15PM +0100, Robert Marko wrote:
> +unreg_genpd:
> +	/* Clean up genpds */
> +	for (i = desc->num_threads - 1; i >= 0; i--)
> +		pm_genpd_remove(&drv->threads[i].pd);

i is an unsigned int in cpr_probe(), so this loop does not end: once i
wraps it indexes past drv->threads. Any error from cpr4_init_parameters(),
cpr_configure() or of_genpd_add_provider_onecell() lands here. An int, or
"while (i--)" from num_threads, fixes it.

> +static void cpr_remove(struct platform_device *pdev)
> +{
> +	struct cpr_drv *drv = platform_get_drvdata(pdev);
> +	int i;
> +
> +	of_genpd_del_provider(pdev->dev.of_node);
> +
> +	for (i = 0; i < drv->desc->num_threads; i++) {
> +		cpr_ctl_disable(&drv->threads[i]);
> +		cpr_irq_set(&drv->threads[i], 0);
> +		pm_genpd_remove(&drv->threads[i].pd);
> +	}

An unbind through /sys/bus/platform/drivers/qcom-cpr4/unbind, or rmmod,
runs this while qcom-cpufreq-nvmem has the CPUs attached. pm_genpd_remove()
returns -EBUSY because device_count is not zero, the error is dropped, and
devres frees drv->threads with the still registered domain in it, drv,
the MMIO mapping and the vdd regulator. The next frequency change runs
cpr_set_performance_state() on the freed domain.

> +static struct platform_driver cpr4_driver = {
> +	.probe		= cpr_probe,
> +	.remove		= cpr_remove,
> +	.driver		= {
> +		.name	= "qcom-cpr4",
> +		.of_match_table = cpr4_match_table,
> +	},
> +};
> +module_platform_driver(cpr4_driver)

remove() cannot refuse and the CPUs never detach, so drop cpr_remove()
and do what rpmpd and rpmhpd do: set .suppress_bind_attrs = true and
register with builtin_platform_driver(cpr4_driver), which has no module
exit. The platform_set_drvdata() in probe then has no reader.

The APCS device link added in probe is a managed link, so unbinding
qcom-apcs-ipc still unbinds this device. That driver's remove() also
unregisters the CPU clock device, so the fix for that path goes in the
mailbox driver.
