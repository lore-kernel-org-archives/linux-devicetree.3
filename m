Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622141;
	b=tAEevMcRX59KrcuLM1ibsomvZRSgytH+Jk8qlheAjLuSxXgwJ2MnjWjVZVysi0Mmqym1
	 Raf4+iVjKTG8wYKE91HCXt48CQBpvFvxy5vkmnFYMDWBhkNK3+lCXRyht/AvwKVIdbTQs
	 rxntyLrAsZdkrIHiKiXrwVNzmdCxUCTF40j9TJo+0OEsLZqmaUrEr5Jbtv36ldTJud+ps
	 UvX1DuFgXagY8uPsVw38pERBsJ/U+cJyzv2cXL7xhiXl4u1IopyrrEbJdw1hJPQPascmf
	 6N2YKJ/0lDe94AMDAdOQkOAjPoAIBoEAddfrLZgj9Trg1GJT7EgdFM/XmTL8Bfo/EfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qUBBodaxAICie2x2+1N1P/GGisSigoi9pG59/mwc4qo=;
	b=zsuF7gkA/EHG1OLQwdTGqTxz4UHXWdwsLeb1YxQ2z81kRq2vdwHCcRG4xeBNBm1sbzaA
	 4z+XDARKHAP4BvYXhOmwhczBePuOiiULJWJ+BFmat+H2SHKjHuUuLvB5jzyyAauNIzEy9
	 6HHhNW/rGQfJ/Da7sp43Y0vigS9w0IBU4K/2xnIVfQZ2WGEKOfmbVIEXlx+Xlvub980ic
	 ZzjCbFpgJnOnwxT0Ubn4gIHRh5EMAkWd50KvlNf0lMtAGqxJd1ONyS+V0eprs+fgKlUo9
	 Vq80iVWEMc6a5wfM4wQuQ9EXO3wnOtC2/HUzuwiJ7XPrOBJYNfR5xkN/5N0XW46XTAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z3b3L7qV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q8BPydTe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74252606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74252606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z3b3L7qV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q8BPydTe
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aB7Y2475486
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qUBBodaxAICie2x2+1N1P/GGisSigoi9pG59/mwc4qo=; b=Z3b3L7qVwMyN36kq
	23IKvKGsM0w0+97DebPLqqPeSaKg64oawtQJx/mwqZEEhnvjACM+dBo+GTCBuQF4
	ZXv1tiHdTagj+I1XNgLezjwZDzNxM/Qji/XBrT5ebKRjsjxhSw3bCDeDozh/bjUP
	r45JhWKwPn7UKc1mfyIstgAlWbHCjfVFaIjnZkcLn//0COaLe8Go/Z+wZCbOlMfg
	GFBNiErCcy8fx76PhXg/R/xuD2JaWQiUmWwHF1JOoBJqcIr5KVJWO6qKG7XfCpvL
	ceBlu14vTakECEcDwbKe2rW8TSYHtJKunaDF/ecFcOaW3FtrvAAgDMWeS5092GnV
	ZY1URg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne26ex-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:15:39 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so4307742a12.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622139; x=1799226939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qUBBodaxAICie2x2+1N1P/GGisSigoi9pG59/mwc4qo=;
        b=Q8BPydTe0IHzHCnjmX2VT1vFggIFXHKkyC2mLKzjgLZrfQzQ1pt59GJUMf5Hrt1PLs
         xpxtpPpb30nUzlMLBN8eV4PYGaMKipBE44+GdW77My2oWIYAKmx3NRGNoLwaEdVhSBh7
         VtxVTVHTsWsf+iwGv9HQjCOzB8dmQTwfuSifzPq3BiV9vWiU+UPJPeu7qaEGhAu/VYsn
         08QkVJnpRPYoOnKGjzioFNSHOsDkNK235iDekoZ510gzz9wVhEIGf1xPKwn2Ns6eUEXK
         ED3d8S7cMXYSk11bnUrxITHQmnmHwPXkGyK3ikkUI2AKiLlUfG0CY0faNVh4SzwDTlfO
         wo9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622139; x=1799226939;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qUBBodaxAICie2x2+1N1P/GGisSigoi9pG59/mwc4qo=;
        b=JIap0oyXGRVUGWHBVGyQ7yBwAg5Y9aA1/SAe+E4eYSJ4zXmRqmi35XdHsZlx3xszq5
         xpfW32Popfz2KZQ7kcuAd/PYDpYgJ9gnLNsM2rTkr6c22QZepr1MtzWRZHDOK0v7hBaW
         7IYhvMKKc9Hoh7aeILGi9PxJL+xwe7A5mmMvu5ZvDZYoBiDDxCR3POhddNRVfXeoNABq
         vfclRNuacuvUyOKzhZfnwWEyQNhrMj1cmdBThbnatqk8kXFMIdwA2rGkAtaQFCmz93Ls
         OB6OMjAEEYK8WxdqEK7c2WX5yhn1ervT6tNfiYdc31bizjMd77Xu8jYkLjPHogIMdR4K
         v7Xw==
X-Forwarded-Encrypted: i=1; AL+hErGL8e1h95D8FtURcoHxzQ2cZECtjygMUMkn/kWNwRxAvu+hle1uMXtArVtxc5BoYn/GNEoDM4lKGQvG@vger.kernel.org
X-Gm-Message-State: AB4q+uGFCPk5OW2n5jfNClPKhqfNhOvwFCQZZSqC2wPi2ephJdb7DkMR
	FxIbfyXU7PSZ1udF3rUe+makZ71dOAFxIueebkI/x1KwkY9FYYPX1riBM5tjQhNhZtD9qk0enpQ
	c+6eGN3eGIIS7q7sU9oEe4COn2tarInZq2ctKucIlRGwJYX5NUojkbcnGLc+JmdII
X-Gm-Gg: AZFdTZfmY5ec2VpIrx6iqxzFNX+ReRdGr99TDKNw2paLVD9iqlINz8D4fFekz/vfSvc
	5B48MPyJXrLiAPQIKNmqqHra1Tb4LZTxRK96/jCHmwlJfNw8/1UxCDXUmGhtjd/fvasxY7wYkCC
	K8X0PZx1lk0haWq/FfIUz7hXTJIFHgDi2Uo1MEld8PUwRY7VOJki849AYYszYREbFMD33556JCh
	3hzDbXZVRZVhxBFyUH6tPmNjSULAnCvmcKHC/ZkQtXjN6meS7w8lDON0IQdbUaU2i2d46xLgDhx
	v1i1jujNUE5zCuWN0Sf91hjXk7B0n7xZk/WhVO3+8W3SlDCEz/i/tXct57azqBbzl2iTG9isBKr
	Q8IVJ0fY7oYZz4VrYPxW6Yj3yPuf0GjLILDkRZZQalDNEZxrFfCbdVjoqfvsqU/nx0OsfrWiRJL
	OP8ZOCF0NXdgxbagk=
X-Received: by 2002:a05:6a20:409c:b0:3e3:37ff:3797 with SMTP id adf61e73a8af0-430ddd07a07mr15724829637.45.1798622139032;
        Wed, 30 Dec 2026 01:15:39 -0800 (PST)
X-Received: by 2002:a05:6a20:409c:b0:3e3:37ff:3797 with SMTP id adf61e73a8af0-430ddd07a07mr15724812637.45.1798622138360;
        Wed, 30 Dec 2026 01:15:38 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm23086631a12.12.2026.12.30.01.15.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:38 -0800 (PST)
Message-ID: <a802bf8d-3f52-4b22-9c58-d837c05cdc9e@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:33 +0530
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
Subject: Re: [PATCH v7 4/6] usb: dwc3: qcom: Restore VBUS override after
 system resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-5-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290507@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290507@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 4E7vFnI4qxmJaYmKUC6XGi7y4RhTLXb-
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34cbbb cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=jQkre36gTu_3zxbIXJoA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX1zN2guQklx3a
 ij83ax0k/XrQN0YfbAI+5uW42rqYQAEIEaR60+jaPV0PSG97c3llYJ7aXYvMfvbk5V7X4+QdW50
 AsBFSc3y3VDKKbelkY/96/3QNGq+oCE=
X-Proofpoint-ORIG-GUID: 4E7vFnI4qxmJaYmKUC6XGi7y4RhTLXb-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXyOY9hyL8ZWlD
 Rr/frg6WY7Glg09qzuf5Zjh7uptxv5jQ+JbG3ytkord4vNwqBiLIP2JQi4uTHggkDn0MLeQyfSB
 q/Xu0D/2QlPxplGh97B701KhyeTMjcobak5rl5gBEm531Yo6mWCY1zTzqej3XKr7BIi8ffpnVB6
 qNOgljbhHwUvslQi7BEtCtwktlFCVrET8eGJk9Ly7lhSUWlABqMbj6H2avKgNmxyEanKYGabGrD
 mbC6MmVEXGiYvOADzSfZzipatjk/OuXW7l1muotzfIx7eV3U8nvy7zqaPdSuZzwtLk3PGvoM3jx
 FD6bDUY9xk/J00btrHpIATS7u4XAXzNfrCxPTKgItMd7jbLce1uluSSzciD1CGF8LthTgtW5bMA
 5laSt069+wcPARTmsy8I0/s/UK3mIb9Nnlz/K4mlkOw7hhAhg0Igf7F5r1+Xr779eu/VUpyZa1i
 I123RVkG+qHYP8XPHwQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:36 pm, sashiko-bot@kernel.org wrote:

>> +}
> 
> [Severity: Medium]
> Can checking the raw DT qcom->mode here disagree with the core-resolved
> dwc->dr_mode and miss restoring the VBUS override on resume?
> 
> dwc3_get_dr_mode() and dwc3_get_forced_role() can force dwc->dr_mode to
> USB_DR_MODE_PERIPHERAL (for example under CONFIG_USB_DWC3_GADGET, which does
> not select USB_ROLE_SWITCH, or on DWC3 >= 3.30a without extcon or
> usb-role-switch) while qcom->mode stays USB_DR_MODE_OTG or
> USB_DR_MODE_UNKNOWN.  In that case dwc3_qcom_vbus_override_wanted() returns
> false and leaves the VBUS valid override cleared until a gadget restart.
> 
> Conversely, on DWC3_GHWPARAMS0_MODE_HOST hardware with
> CONFIG_USB_DWC3_DUAL_ROLE and a DT setting peripheral or usb-role-switch,
> dwc3_get_forced_role() forces host mode while this helper still returns true
> and asserts the VBUS override.
> 
> Also, extcon (dwc3_drd_notifier()) and hardware OTG (dwc3_otg_update()) do
> notify dwc3_qcom_set_role_notifier() and enable the VBUS override in device
> mode, so gating OTG mode on usb-role-switch drops that override after a
> reset.
> 
> Since dwc3_core_probe() has already resolved qcom->dwc.dr_mode by resume
> time, could this check qcom->dwc.dr_mode instead of raw qcom->mode?
> 
> [ ... ]
> 

The helper has to give the same answer at probe, where dwc->dr_mode is 
not resolved yet, and at resume. SA8255P states dr_mode in DT, so the 
cases where the core overrides it (gadget-only builds, host-only 
hardware) do not apply there. Extcon and OTG-IRQ role changes do reach 
the notifier; only the initial state applied at init is not covered, and 
the comment says so.

>> @@ -498,6 +518,13 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
>>   				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
>>   	}
>>   
>> +	/*
>> +	 * The reset above returned Qscratch to its power-on defaults, so
>> +	 * restore the VBUS valid override set up for device mode.
>> +	 */
>> +	if (qcom->state_lost && dwc3_qcom_vbus_override_wanted(qcom))
>> +		dwc3_qcom_vbus_override_enable(qcom, true);
>> +
>>   	qcom->state_lost = false;
>>   	qcom->is_suspended = false;
> 
> [Severity: High]
> Does dwc3_qcom_resume() also need to restore QSCRATCH_GENERAL_CFG via
> dwc3_qcom_select_utmi_clk() when qcom->state_lost is set?
> 
> dwc3_qcom_probe() calls dwc3_qcom_select_utmi_clk() when
> qcom,select-utmi-as-pipe-clk is present, which is required on HS-only
> controllers without a usb3-phy (such as SA8255P).  The reset above clears
> PIPE_UTMI_CLK_SEL and PIPE3_PHYSTATUS_SW back to defaults, and
> dwc3_qcom_pm_resume() then runs dwc3_pm_resume() ->
> dwc3_core_init_for_resume() -> dwc3_core_init() -> dwc3_core_soft_reset(),
> which can fail or time out without a SuperSpeed PIPE clock.
> 
> Caching the property in struct dwc3_qcom and re-running
> dwc3_qcom_select_utmi_clk() on state_lost before clearing it would restore
> QSCRATCH_GENERAL_CFG prior to core reinitialization.
> 

Same as the reply to patch 3. QSCRATCH_GENERAL_CFG is restored by 
Filippo Falezza's "usb: dwc3: qcom: Restore UTMI PIPE clock on resume" 
[1], which this series depends on (see the cover letter).

[1] 
https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/

Faisal
