Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551826;
	b=Tqw/NXtoTlIixPU0EfbneqyG8t/C4/8wBYQ3UZfVWp4b2hggwFp79QwDHUXDvTzcdIPa
	 RvL+PmObcH8OYDw+E/LNoAS3QvwlxyEoUL1eEtgYYsuohDxWfye/43TG3By+VVhfU4OEn
	 sbRVI23F88ZgP+5DZwqHfVDHvPrFlQrp7bQJn9qqyfxxFFIt9qrnCOYwsQg73jcmAB6Ri
	 Zjgb75Y358PkMlcPmFoMJ6EUjc77DrbgL/T+WNIEyKrlZqi4sBc/0XuHdNtYz1+4O4zso
	 pusOR/mfrGZe267L22lWFUlilwTVc6Q7HXKXv+rx9n0yiWIyCMc93MDhTkOhlZTWziw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cPhl35MOwxYvA1RQlbaeZX9kSWdm/YmfILaFCLxHtNE=;
	b=NNyirJvB5nloFtjewz3g01xfOZnny5C4Uf4U0jIrQPXj2yiNE4ezcE50e1L7CvKwKqOi
	 x4dkYWpcb0Ixjp144Kf4mqpN5HPnQJapnMRmZ06ll6kNmglfVKH2xkf6KSGW9ywZjwjAi
	 cb21NWkBdL7WhThNm9XjVFL081AvnrL4LyShHUnSalePovAWo1/4wnfCGBo7bkG6di2gx
	 gELJuCkZR6c7H4a9IzjAI1AmEiihHMkwAz5L4Ib6MiIb4VLngdzneduCQWmP2mAprXXem
	 TH5JVRSQj6QAi6tMaOriAFdzd6SlqBaYcKCdFseYlvR+GDIJ9xxcuEwhIFc8+DsbsQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cPt9pshR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9xjaVTz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B74606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 10:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B74606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cPt9pshR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9xjaVTz
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66aZvT2202091
	for <devicetree@vger.kernel.org>; Sun, 6 Dec 2026 10:10:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cPhl35MOwxYvA1RQlbaeZX9k
	SWdm/YmfILaFCLxHtNE=; b=cPt9pshRAlNkWwVoD3q/OqPp+COat5+1yrrlqQLU
	X/XW5UkFBbuQLt8OVXzHFCrWmlVu2Ynyr3SF4T4BF+NfWlXVFiGEasrBUCC1kFpV
	hVzN0FCoL9XoyfiTD9t/pHexxA5jSOUL+Clvlt7C0titQSxygaOlQLA+uj50n4Xa
	PbxMTkyFFeE2bpYyZ8FTIXOHdOvHdPnbl1g1W1aXBA9T1liihdbM5jRZyd9von2r
	PNlRPw/nELaQfYJOa+p7245jI80jJKulRJTPlIvZBmhm3kcdIgcY6vYaQ1Kv4loF
	OD6tNc1l6zYe4CBF33YGu/daFyY8/sBZ+4Kmq323FwOR/g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshk893-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 10:10:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so264303785a.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 02:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551824; x=1797156624; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cPhl35MOwxYvA1RQlbaeZX9kSWdm/YmfILaFCLxHtNE=;
        b=H9xjaVTzXUzWzJ/MzYUvMJUQD+bYFCfXNtw4kY24QpTAe9Cp+xZB7WbDIg5SM0SMMW
         ingjotZIMIsBZy23VZIfKdiUpQuruXznuzYrIOdrkRaPzMu3mUc7Ukua3oOxBsDAPr0a
         yR99A0e6TyvqCGG8kSss7MZhJIKABPVaaqrkBc/vepvSA/p6Ccxo8V16LreTes1YaBug
         riC/R4O8laxkYOV0Hh8X1PZzapoXJzVavU5Qa/SP13RAq2hUlSh/AuFzvuZxjGv6IY0U
         AzSJUqkBlw7CaQ2dh9KiHtUI60T8i/+W8ecBSGbJAwfdJiwYYFM6nH7PGZDjXzAQuU7T
         Dw1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551824; x=1797156624;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPhl35MOwxYvA1RQlbaeZX9kSWdm/YmfILaFCLxHtNE=;
        b=kvJC7ok7nQJsLTVVI1CACCcfjgUvLPN5yr/IK/eX6N1rWjhQmPpkCHIoGCYtaSMImo
         HHepb9XpF75baYBDDMHmXOGO592RXsSL7TjLBp9HaLXp0X6OTz/Brsg2Wed42xbM1nsl
         vph3BcGKFXifGqAcBebApwxpzg3GeX6PBs3f6hBBP+jGaTNK0VDGUg25dVkNuWqQ/XhB
         Qk6T7h/84yZXC+4CV7uk4tpDFVfA1USlkhBPQyFPckBCi1aDQUdqJD8t+Es5NiyDA4cj
         sVEWXBlgKx9cUlZI4XOdXsSwiRfCEKXeqVaDJNcTxF3cCpFXBEvfStpHyIqptm98uKGh
         eCIA==
X-Forwarded-Encrypted: i=1; AL+hErFozQ+fLy912x2SZYN4KTf7bf2gwROvM1jB3SkzWDiqFZ8ok1CuPTNmEGdeYOFoV6l6IlcCxGCzQsYS@vger.kernel.org
X-Gm-Message-State: APuU4Z8/1qVIn9MqZkMMWKIDZn1iYZrVmhLw6rHinOjXvg1u/gBKttJ0
	gEkJYYCFlPYWn5KtqrcRqYYjJvt9mHbrK1PcvzUYI5zvyAQgdgGEexVYepbnl8n5MPofewefmcM
	Qs3w6wdbg+Wgl1/1NfMLIyCjXuELau5ARPJuszZogFUOc5Fj/vsfA0k3vuSf+SZW7
X-Gm-Gg: AZFdTZdOPUhwpdhbf40HgWLDsN0VOEz92xTJpQf/Wi5h0W/Q5SP94SCbnnp9zuWqAaP
	OdU7df/5TlsFqsUnDUJNZTqvZMR5ViCXtb0lT7BNHn2ouLS/s9aZd5mhFrb3t2QsHMb7FA/MMUn
	Wl3atZeveX91md5MV9BazJriebrAzIkAAUM0DE9n2BV0ACQmg/+ugMmyV4E9pHLpV51+RSn4slz
	jZULpHtDBi6NIydNSJLD4MDX2x5ljTZ5RtItyTVe++GkbMp0RlRgRrlUMrRX7WZuBKtyTIgG1fS
	KtJ/itFkGuZ8+Gqsf/nvSrr+8A6R4RUx7OHbVopllcJCASJbN2hKtCiNvTPIz6EWvyUFJjxo5Zb
	RrZPf+i8/KnsXy5xr9SvzW9XhYdkovJvU1EekZSsDVoxooQmmXYOzXsTvLAUvuBlmlGH40wdiLa
	PXgo3w8DLyM1D2YmciaOYVE8nCq3WkR10W1JZg1Be+WJ5FZjOg/Dd012FQN8KU
X-Received: by 2002:a05:620a:26a4:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94a827da5a0mr1101360385a.34.1796551824405;
        Sun, 06 Dec 2026 02:10:24 -0800 (PST)
X-Received: by 2002:a05:620a:26a4:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94a827da5a0mr1101357685a.34.1796551823958;
        Sun, 06 Dec 2026 02:10:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c391b01c3dsm1043042e87.36.2026.12.06.02.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:10:22 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:19 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 07/10] drm/msm: mdss: Add support for MDSS on Nord
Message-ID: <km7wcono2bzc5r5o374pjq3nbyyhykt3vkbltfnnx54uxwnhaw@mkbjszmddbey>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX6gIsx9kg+tn0
 ESjUaOcupzczW9JBhXa3rd0pYGgJuk2aTaBMZdZSGD4hNZ9SSrrenzQHh21wqWeLBK8krcQalrI
 loRqEA+pXI3udbt1gJUuyDd84aSfc0E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX+lCEwv/4YRe2
 HzreG7M4FpNfdxrJFgHXYCzQzOV0lhHVYIAjsPUJhqwgib9pg006DRCfUdny2lsf0ZooTtatQsT
 Gj0JyKaRgT61NAUuW18Yx7F+txgbLQImWkyNkQnf1iyTe0W84wJi1h7OIkGfX0/Qe2sGdrNfkKV
 qygaBgQp6A48OIT/0GSiUzbVyKJ34yfio7p18kXwpUOq/csIb90X7i0vDV3NlMslS3z9cXD09eD
 JLdNjVKqtkVdTTaAKTNZ0JZUQSv0rOQtc2wzk5C13TJBx3NMOuzSbJstRiFZo7+OEPgbGHsLe1m
 JEFIXc1EBaghOn5205KqKtfbsJnk26dtif6BWO44a+9POWohYCWrQo9ylTeURfL9f+ryF6XhPwK
 PMJGjIlyDxfFQ9Dg4UCa95BU/F+rz/mEbCaY5VwvCMT+dYqm+09zDspaquOVRCB+UL7l8pCYkK9
 Wiaq3bDSreURgrpn5mg==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b153491 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=q1PPgigc7BF8OTyXO64A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: cAUvP8UaA_mIhYk5unyq2Sla-aw6-nOR
X-Proofpoint-GUID: cAUvP8UaA_mIhYk5unyq2Sla-aw6-nOR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

On Thu, Dec 03, 2026 at 04:06:17PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add Mobile Display Subsystem (MDSS) support for the Nord
> platform.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/msm_mdss.c | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
