Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359827;
	b=tNqRt21BRi3785WGzomNB0TpuUU90HU5XXu81zqFb77JmWZFnaZqBxc6Aut8qHXA0qfb
	 h1wDxVZOBlkNrC5aDe7NT1IKmNhNvZW3Wpt08eVEpBx/CZhQslaB6EseWOra7HATEhayQ
	 EZtjQCs0T89ZKsPcomnLE40FXnrfaQznYGrmvaFWNk7NtobdxVqt5KIzlvoOwuDXR3WYH
	 3quuiDs6zhdsIsJNM36WRycIV0qEjKNStMFuyVGb+lua9P63Hc9eq58np7RDrBV3fMtul
	 rarxzpzafw0AlMGXFA7yFOhGJtDgTij0vREzUBft+J+CYUcrabvf+6HB4pil9cNsjPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
	b=EV2zoRvm9kuEqNb70prBVeR3AXhhN8RKasBiU5JiNL8Ckx2qkXqAARe9z6qSFEdyLL0L
	 sFcd6kDhbGk/3NFOGkJ8Vhzp1hqyDhLcECcMw1tWLZqX//in0j8X/sDtfg+hsY7nDWV4I
	 f1JYDaqSIPgjmHrNoPNVBkFZ9TK0+ySOJIwR/e88RVKYV0DeZj5j9GZxDgnMQycTv/tZ8
	 Aa9JUpXFHUL73+ni/Yjduc2zW1J/0gr3mS8abTGapuK+oF5ZdR+An4XlWYlV2Fwmg7Se3
	 hzqHZzGBamc5gBPHugeYsZHmH6jmyC/zmBrc3dKbEFbVV0hBwqhEvW79X6RxGQAdlqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fejUXYuM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFmEpaTx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F169606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F169606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fejUXYuM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFmEpaTx
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwxQM3110068
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:37:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=vNfUYaQ+eoP8LJG4Ffh5j3V/
	xV2UoetoiUpaHcHrBvY=; b=fejUXYuMzg8Hik19lKirOCpaBUzuliig/pvoeJfP
	yo1ybnFGKTe9p4YpSck2g/LF9bxoqqWk4da9F5bpL/c9vUVO/uMFQQw9Oogli8ha
	XIkWZbY6fRfD700aSrX2zz/UYKkMbV3RyOERuSeyouqnjdI9Fw97Ts/yc1TxYe/K
	NLU3VhksjmMGhjA3HKkxxCMXibKWrX4uwWXCrWT8jlJnzJzBDy+6KBnACgp7yY1O
	FV5kL0ZJKg3I1LZcPlDpD9bUvhbR2rZK/TeRC+wsXk9J+sjvLMDfI4Zvo0QMrn9s
	5PgqwWVQ5DXqIjWkohDsgQ6zMhlyuwOBIWqqHXamxWv/rQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy43fau-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:37:05 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d7544d113so21401671cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359825; x=1797964625; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
        b=TFmEpaTxFcple1vMIFHF/JvABNwV6J01cLb9eF4vkhzCmjsQAXEuKm9X5vyS5JbGxN
         oZNPpSdZecp+ZZAFgSgs5yMAb9SFM/Q5WItoDTK0NdmMOK1gfODhNMv6ELt/NPFe/Kwk
         70tMW3kBai/evGCFbwUMZmh6oDMHSVFCpPFwl2qW52p0aOmjie0Aqv58s37jxiQqBodO
         X79LSQxByGxylEi14LaPpuOkse4lc6mSbsJnfildTlXSMIubdOzIVj+1P0O8eZQgM/Ei
         zcWnvY+vbvD/dyxH6bZtOjLQDnlXvAv3bNTDmUIRSLK9ajibEJTbF52v7YD9+i2O2dDt
         YBqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359825; x=1797964625;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
        b=ToaI+YCLTzELUO0iLWrsg9U38x6IJxZ/X47DcJnXN7igwCCiR8k1HRS1wTijkCz8Sd
         Krmnq7M8OYqKmJbFggVy2Avdmw5A/8FHw+ARNczhOrllWvCv2OaPhH4UEzUSbtihKRm6
         VAh1jflADJPwklIVbZzdResFs+VovFUu6T5kA1bQIlakzkZ27y2neFojLZXli+4aeLZz
         aw9DHRU/nNfAchOCsS+OZVN5+Bt1cfoLPiZDToRJDKmwmxyw6jNajb/cle/FZ40Hxeat
         eXZfCbjkN31CcX/8iO2mWC1407PqgN+giTmiL6gz8bLoTnhkXNiYSNmkhmnF7FfTDqHo
         Z8/w==
X-Forwarded-Encrypted: i=1; AL+hErHk64A6GSZZiAPAX8aSHPl9+K18V0Tivoc6+si70KWX2x38+igHUThHG5cCKWbwiZ24WaSN+IlpfFb6@vger.kernel.org
X-Gm-Message-State: AB4q+uGKefKzHMJHs0jKiphocnlZY0eeTzBOT9cFSvwOKO/qPuqrdicp
	lSiOQKHkuGYbG6kmU13GJM/JauXhe1dpGSbdTQ5M8O5tjF5EMzFA7JXifXo8YyQBD3KvD0cg5Lw
	+8orNIERiUliYiTMe9H6vrJHXUB+mGZb5UcnvT34JgCb5l5cNpFHr0JnpY3cWx+ag
X-Gm-Gg: AZFdTZcWtlGC+1oiqULKnOW6zhZUTqQmOXaMJuQQG5bSh/Uyw0VtnHEfO3DujIZ7i3X
	j2FqA3Gjc/GT+LvmLXuRUI/w955IHS7genEVGdBSADFjHYkKb5NBgRRTcmQtcuoEf4VlMr7zEaL
	09mvelGVajYbXuQTjnEhZtjiuoCLWi3bx/WJrg8eHbrt86klxAmqqTXsR9vINSMtdGBaSvb/3CJ
	okUwUdUvaqxC4yM5iYzMyUZ7R/ndadjHVmOtRyjvT6CI9dtySgsP2Qq/GA1dTXl6Ie1VN3zlD99
	D3frzBLm1yUDRduGCdgO0EEFwSMzB8dpjoad3sL2YVYTx4JHH1tV/HVg3eVGTKABbs9kwGL9tS1
	1p6Y/nfJ/HXXcRFahvMcMN0f4NsqfHagpLesktaaD7tBbZl0Pbl9tBL5z7hOpFLp5h4RLBu10HA
	cbSiovioqhJDeulXSDWEM63uvvUp2/RjCyEW+D7eE6CQTSYKiVaIle7qoplbXcsz8XXcBco2zS
X-Received: by 2002:a05:622a:8d13:b0:55e:af3a:ff59 with SMTP id d75a77b69052e-5603dcc2f6fmr4056241cf.39.1797359824658;
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
X-Received: by 2002:a05:622a:8d13:b0:55e:af3a:ff59 with SMTP id d75a77b69052e-5603dcc2f6fmr4055661cf.39.1797359824157;
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8da84191asm6753021fa.26.2026.12.15.10.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:37:02 -0800 (PST)
Date: Tue, 15 Dec 2026 20:37:00 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Peter Chen <peter.chen@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 05/10] usb: chipidea: msm: support the HSIC asynchronous
 wakeup interrupt
Message-ID: <owbhv7vtgskl7awsawgseemppfuttyvogcbcpirumf2vyjbb2y@mrvb6qa4bw2y>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-5-e5f93ea76ffa@oss.qualcomm.com>
 <aoVOI0euyCIZq9U7@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <aoVOI0euyCIZq9U7@hu-petche-lv.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2188d1 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=XR5CHqxU8HvLsaBWe4oA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 0IQrua7Y4-e5TIW9w4FDdh3rpccaAii_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX2Ee9uz97+xGD
 zFsRT0EUn4iK4fhQV3nxTrGWMh/uHLSgHRqzHCRtXoILYwNSZGf65DErUWYYQL/WL/YvFk+Tmvw
 74NCJ4WlUhaduA5Cvvbi81uhCu6pKJuUWdTpAi7UUOVMu/DQr5AHvSgM87FfRSQl+ymiRJJ+d83
 64hn2fYn75WAxsz6GWxUAvhiI+6XX5QBkwW0th8ZBIoUcFQZLZ7kYbgXKIvYDlJ0hiRKQSURoJr
 ljqR8GyHvNVxKs1GqsRIK+uZuv8jd7CoU3QhAHHlecBQDYt5A82V4N+fDD37zZmqggz12PCjEXw
 ogSlx3T5CSBkUpRoHH7+0PMfYE2c8VJQbVZARK4o82L82kYb9oXXH8Midq/KjgckdJFpinNUDML
 llM40EBJs0Y47jVRYjI2OZnBL0/OZ7Cj2s5Tp27HtnJ7Ev6EZClD2dHvSFLyM51PjrYA1eBPd0B
 FVWvBl6EFKtgcqHe1RQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXxmtIYttGtriQ
 OHRLo29RlVhYh7jwfAPUYpvykHzw/PJckynW8j9o8762nkUT7j38eb42PqBrbPpv2/+sdrp3ZsH
 3zHq4+/hjdmcv+PDISblUTjfonh+FEE=
X-Proofpoint-GUID: 0IQrua7Y4-e5TIW9w4FDdh3rpccaAii_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:33:07PM -0700, Peter Chen wrote:
> On 26-08-10 18:42:09, Dmitry Baryshkov wrote:
> > The HSIC instances of the chipidea controller runtime-suspend with
> > their clocks gated whenever the bus is empty. HSIC has no VBUS-style
> > connect detection: a device (such as an onboard hub coming out of
> > reset) signals a single connect event, and if the controller is
> > suspended at that moment the connect is never noticed and the device
> > never enumerates.
> > 
> > The hardware provides an asynchronous wakeup interrupt that fires on
> > HSIC bus activity while the controller is in low power mode. Pick it
> > up as an optional second interrupt and attach it as a dedicated wake
> > irq of the core device, so the PM core arms it over runtime suspend
> > and resumes the controller when the bus reports activity.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  drivers/usb/chipidea/ci_hdrc_msm.c | 16 ++++++++++++++++
> >  1 file changed, 16 insertions(+)
> > 
> > diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
> > index 3ab3daa78e34..e28ea87f9898 100644
> > --- a/drivers/usb/chipidea/ci_hdrc_msm.c
> > +++ b/drivers/usb/chipidea/ci_hdrc_msm.c
> > @@ -4,6 +4,7 @@
> >  #include <linux/module.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/pm_runtime.h>
> > +#include <linux/pm_wakeirq.h>
> >  #include <linux/usb/chipidea.h>
> >  #include <linux/clk.h>
> >  #include <linux/reset.h>
> > @@ -173,6 +174,7 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
> >  {
> >  	struct ci_hdrc_msm *ci;
> >  	struct platform_device *plat_ci;
> > +	int wake_irq;
> >  	struct clk *clk;
> >  	struct reset_control *reset;
> >  	int ret;
> > @@ -261,6 +263,19 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
> >  
> >  	ci->ci = plat_ci;
> >  
> > +	/*
> > +	 * The optional second interrupt is the asynchronous wakeup interrupt
> > +	 * of the HSIC instances: without it a bus connect arriving while the
> > +	 * runtime-suspended controller has its clocks gated is never seen.
> > +	 */
> > +	wake_irq = platform_get_irq_optional(pdev, 1);
> 
> You may need to consider error case:
> 
> https://lore.kernel.org/all/20260807065619.30604-1-phucduc.bui@gmail.com/
> 
> > +	if (wake_irq > 0) {
> > +		device_init_wakeup(&plat_ci->dev, true);
> 
> USB wakeup may NOT the same with system wakeup, the user may don't want
> USB event wake system up from suspend. You may consider the solution at:
> see data->wakeup_irq at drivers/usb/chipidea/ci_hdrc_imx.c. 

Sorry for the long delay. I'm dropping this patch from v2. The wakeup
interrupt will come later together with the runtime PM.


-- 
With best wishes
Dmitry
