Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860831;
	b=DaPvCXl7oCI4ZZK+Qz2PjmtW90kaaar3B/hVcataW/UnhwF7Cc3o3/zQN32JBMJc2OCy
	 PUvsiLf0SdztXhx+tHbZHt1Huhip8npFC1cysWBJiyY6QDtcd9RtFYRfeGZrrf2ptBQiP
	 izhMiy+eVkUW9aBiSXZNsYqozJzUJRzQrOzMzURvTybOKmN/Fcy8jUnSCURW4kcheZJtC
	 UZNSHb7sq5KmcxOzWkhhCOO9i0kcqoV6mOOwClTTsWD4k/kZ8o+QRJ8g8W7IeJ8Vi8BMi
	 zHdgmq0y3uZumItEZSvAsI7D9ixU3/QAIowzGpVrRURGLomgC1b/F3xhks3cjXH8o4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZYYvTS5DIGbqAwLQO6gWQPLAYEY0CjBoYuFi1nQUXX0=;
	b=wlV0OoR0Db7lZboBU9SzhSoso4ozuRkTcqCgNiDwzmMp0dlJJBugv3MiWQwSdHHqVCAP
	 nZ8XHLOIUGHC5VD9Y6y8jfc9VSxtL+SYSlfl78qRpcBI1fO/4YZYgG09+Ry3bzHnRyOSm
	 7E1Q321Tw8UtztVbc7zq88D+jXOc05ZOuSPEOyUuyWIOy91gLmhoLsWqkuW0XjfUwDV9i
	 5d6lPP2BIcvLkxh0jNin9RaNUUppkq0u/pEzG2DBbCiqBnUQ9/ooxyEu2rZjREyWdU1Mk
	 GVOxO2VNUcGzQkwthSWEFDT1jqukVmgJhJLAgXkUBAIwmh4yEjVsfu3HBlCDLgyLuZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XNKyNrtP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jk8OOyVV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909C2606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 909C2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XNKyNrtP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jk8OOyVV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUvPv2924276
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:47:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ZYYvTS5DIGbqAwLQO6gWQPLA
	YEY0CjBoYuFi1nQUXX0=; b=XNKyNrtPJsKeixqq/zu4z2fUaJp5YNtyS/W8Vpl9
	OdXHP67PNm0dJzsXMNyqV/IrEeKTs7IzncTnZaW8D9R3y+rQvIYzhj8l9rzJ5Z7m
	Xtfz36BDmj+3RqbRcTJqfSJjUoTgl8pf1LIABz7tFLOgqT40kKWM4W2CjvZ0ACoX
	9DFy7hyB5Rsdz/p6t3InIwfvq55osBLeIn2f0B8prEUEsOSw/x2NDi/VWB2DRoYD
	5BjQ+qpAPwsZRVKrTMCConruWyJI3SeWKYwnifXKijdAwAjzpgBRrOM+pJ6u0fL/
	spmzuUWfdn2oOjwGBupKqwpNw7dHoKBXtv9Y0K6BDaN3aQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jscwv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:47:09 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd82e1a896so220742137.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860829; x=1798465629; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZYYvTS5DIGbqAwLQO6gWQPLAYEY0CjBoYuFi1nQUXX0=;
        b=Jk8OOyVV/fQfaO5MTdOhdosYNcdRatd8A3CfIHjMRVNYjhVFVH+kG3o/St1DDNbvUU
         38gUPHIdNqxbpP8p3IzOYypIscf586SAomSN0FaBnjWLxgIP/r8pZ4BYZYr/1ecq6fMK
         q9pYhk/U+32E05A5b3RwSG2Go/XTjEqccuzixWg0T0SsQf4dh8pECixtWlHVSxSH+GSY
         bz+pAXJADJM1aReH/jx6PHndDh1gAv5H1CJ5N/ZsxoX2sV9OZv/o+t/JnyUkLfqBjxU6
         m2sku6sAS0DaJiL+twqYoFGItJ1VMfRadhgF85oqwYPj6EqZwHtHiQ6tAESOwqhwW2yQ
         tXew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860829; x=1798465629;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYYvTS5DIGbqAwLQO6gWQPLAYEY0CjBoYuFi1nQUXX0=;
        b=x1hCCkcv3rOtG2ZL5fpQC+H1kleGyQ5JIktswJDsorqrx3i5uRc5noLIkVwtQGS+Fz
         6Id2cM+Yzzo97tjQjtXMmN6tZRzBQRyHD7EFN1kKdZLWh8wyxBzkflQgNA09Mafow4oO
         dF5NklVushkZKTABzmLyo3Yes508m42OVl8ZRXbQSmtIg4isym74t6mvRHSZLaGeB02w
         n/CbaPXGQrqS8y1/2RvyDsl3XCJcc/p0OQEbNfDk1BcS2t4NYMDIojNpLRVarP7LLwTM
         QY28dtmCrd11xEKE6WYtUX7RfXr2wK0X57PZDKiRqttsfg7rsxG/gucseKbGK34C5G59
         hw6w==
X-Forwarded-Encrypted: i=1; AL+hErEKwN2a2aXFHh8lqs5d9/KC5SiK01ZpLhy2l8tUXsBzLj4FrXxag2xYoQcfQoHdzcqVQk6Z5UFTjSU2@vger.kernel.org
X-Gm-Message-State: AB4q+uFh3X89i/aqp4DNYc+gHQ3wMwUeq2lbd83VTSFviSvRUTeD4OgO
	PkKmO7yKjSrpo99e7NCNRnp5XISai5y5inJihwE7X93uM8+85IO/rifABw1zCX+B4L4tUCfwwRV
	sO8KK+Jd/Fdx6IL9f/0LoerkrpYO+roN5noRH4e+rDLCLllvMJZBfUzU4CAXKuOZi
X-Gm-Gg: AZFdTZfPoJfPoD5BGbyr02jfFCQm7ss5eWwVW/yfzAgK7u6tTy6Tsk5jyx2I8+tmhsb
	MtnCGqa3LaWsE4YiNEyJ89IUgvVHDeegsT+/0m/063Ecj3yTIEMObm1zqJ85Uv8OQ4DnoLi4sTA
	wl053jphz4R8SZ7B3EGDbYYXQ31DWAzW9Z/+c4VyJ7kaitsAvETxt9Qo50ZSEyJMa0ubJS1+Tbi
	TvK60HgczFpDhI9Q8saN0cegN9FpJPTpu6jIEzQSvfmmCGs2wZaAmDzUuq0s6mSZfGQ2o7LgUsO
	uGYtiLGt9KZ3nPzTQ7J+UOFYO2t0aoBRlcrrt8omBXI+j/n9/aIYv1QajdVSdrNiAPijjLAyjfI
	wTwi/T/w8WkXEppgtdSoSTjDub0iBLxmAmkH18WvzoFnYhJxvLEbfdaxS3o3ah0sLoRx1PgcqJo
	/LHJyez5IguIItIaOpf8wkFI6RUuAw17GcXnVvel3AiY5C1F2HwN/I+Cw5gMB9PkLm2et8PSXM
X-Received: by 2002:a05:6102:5344:b0:7db:831e:8dc4 with SMTP id ada2fe7eead31-7dd90346571mr1913343137.5.1797860828739;
        Mon, 21 Dec 2026 05:47:08 -0800 (PST)
X-Received: by 2002:a05:6102:5344:b0:7db:831e:8dc4 with SMTP id ada2fe7eead31-7dd90346571mr1913336137.5.1797860828240;
        Mon, 21 Dec 2026 05:47:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e58cdsm1436549e87.33.2026.12.21.05.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:47:06 -0800 (PST)
Date: Mon, 21 Dec 2026 15:47:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Marko <robimarko@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, ilia.lin@kernel.org,
        rafael@kernel.org, viresh.kumar@linaro.org, ulfh@kernel.org,
        lgirdwood@gmail.com, broonie@kernel.org,
        angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, Konrad Dybcio <konrad.dybcio@linaro.org>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
Message-ID: <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
References: <20261201213534.343361-1-robimarko@gmail.com>
 <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
 <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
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
In-Reply-To: <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
X-Proofpoint-GUID: 7JEbX5ZbCMHUYur0uNLu2jn9DLURejcy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX5gD/4zm70hVo
 5TsqPAksCoRORNG6ySRJ0L0n8hDxdwBoWQRDAMtW+1wAqaatS8SyzwXUraFBccZO+B2WBx8w5mS
 i5F+jCAd0O8d9JKFsp/b71Xdyo5m9zo=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b292ddd cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=tVI0ZWmoAAAA:8 a=pGLkceISAAAA:8
 a=uSwl-76bPHLV_ZvB6toA:9 a=CjuIK1q_8ugA:10 a=ODZdjJIeia2B_SHc_B0f:22
 a=cvBusfyB2V15izCimMoJ:22 a=-BPWgnxRz2uhmvdm1NTO:22
X-Proofpoint-ORIG-GUID: 7JEbX5ZbCMHUYur0uNLu2jn9DLURejcy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX2GfNsQlV4mVv
 tQBN1CxHEHX6dHc8oHpJDWL6T9u34rrcaITgbnrav/buq4J46okx7vfsnER+EHLzoU2HUXIrXQd
 gEYTgLPSiUSljb31OJOpiwolY2WCBQy6c+8FL4QffJYHRVwHL6zdWY+f+xd89b4L6/KxFJaXjjF
 gJqoUFLsRU3jpLsf/opNg/70pZx/qNzxldYtR+PE+GSRXDTrzQaXDRYIX7KHBR3SSC5xgXXxfLu
 5JnTeK3140uylmZq7pOc0vmcubCZxk7qxn5KDhqa+r/R9FoSpkPtidHd2mDgAMkNBR8FZfuNWqC
 Axk5yshBq7PMp9EXbS5aYsAjw5tzMbBVNjW+a97cguTgPK41ITocUpKA7C7zYfDE6iny2HxkUs4
 7O/bR3V+ZIm82P1c4kbZ4kV8xH6b+TXDl5COVpMnUWX16Ly9pNF+sjqeqlguJKbj8XCLhS6EVIp
 Vko4v3Q4uC6LLhuNwIQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210032

On Mon, Dec 21, 2026 at 01:12:10PM +0100, Robert Marko wrote:
> On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
> >
> > On 12/1/26 10:34 PM, Robert Marko wrote:
> > > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > >
> > > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > > calibration fuses, map OPPs to voltage corners, and handle CPR
> > > interrupts to adjust the supply voltage. Expose the corners as power
> > > domain performance states for CPU frequency scaling.
> > >
> > > Keep controller and SoC parameters in descriptors, including callbacks
> > > for SoC-specific OPP selection and array power mux control.
> > >
> > > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > > Dybcio.
> > >
> > > [Konrad: rebase, a whole lot of cleanup/fixes]
> > > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> > >
> > > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > > ---
> >
> > Dmitry picked this up in parallel - can you rebase IPQ support atop
> > that?
> 
> Hi, I saw the series, it should be possible to use that as a base
> instead, but it's going to need to wait until after Christmas.
> I am worried that it's going to stall again as it's quite a huge patch series.

I need to take a look at your patches too. Maybe it would be easier to
land yours first.

> 
> Regards,
> Robert
> >
> > https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/
> >
> > Konrad

-- 
With best wishes
Dmitry
