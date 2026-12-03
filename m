Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796280269;
	b=wOpeZORBQurJBauhOOqVaPabfNx5nJXsM63YcfU/CTzLCVTjqKtzkzb1jPvXeXYEuqxh
	 Z5RSZQ1egleXe8UAFz1IvvDfIcMxVc+eYdndBk4kIZ2nVGVUbH/P9Ffa+FIQH9OzxmBhE
	 AjLURbqt6ukNplDU0YhvDTIe6XOquOUH7ikb78dr64FHFdReRzdsPFa3rL7+dImp8Q5M0
	 FQZ/+oahVnvf4tVkjQgCin0KLthk/9eKwc7rW53aotNff+ZB2kbyeJiTmvwRfqDdgIxmL
	 QSNiOZtY3XFgU9ePS1nR30iCZOAZvyfQwr0OkVaukmF0ikKFr8yAg3uvXfZHIRjyUcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
	b=R8Hh5xijPyXg8UE0zj0ou2iobLdy4XbVMPzLnk6jn5uVbxO5kEKnosBTuIMMblevbsH6
	 ZOfMiF3qrpeyRK88VmEUHPuBUBaro31U+YSxwFVk3mnbHblFYuotMmmjcwk90pdfkm8C8
	 QSoh90qPlz3uCZtRt5TRhy4wBMHcrgBqcdnJZBufZdg+4lwnL6tHphctA+ujEy9DMJlFT
	 j9BLdmTKuj334Q+rYzRAhcjUsE/x/ESaP7MMi8Rdbq9EDPST1iM/bj8gWSf/LGG+S6Wc5
	 WcWEMyoAtt0kvAyO8P0gF7kxP8dfElcx736lsZiqg11WpdRWdEPbTKdHpmSueBi2NDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A8C9606A332
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 06:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A8C9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336BFj707885
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 06:44:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=; b=NMz5P7cQTwj/+5BP
	Y9ZBtBKMSXOYtWJ2E87CxRSqhLh5t5EJaQRQwXUoq4CVBQ3J8+C+lAYy2Lr1i8yC
	3ZVShWVdBDbvAX+VobIH4+Czwgt9jL0FMW3JyfgJkfHIsXSx7iJBvOmZeUDG1jnG
	E4aMMbUl8Dla6EZxKWLUw3t9xiVB8aTV9shlbQtrYl+geJlyq+oTOPOX889mbR8n
	NJI7OUSYqTeS+d+lMWXkBypOQEj39SbohrRagxtB2UVOYZ0CRGzTtcb0wxf/Vgry
	d8D8srH6uDXsh4eyZhkt40f+AbNcHJ8WGC9u88XNEplfTj0U/hVKi83djQEjK1Sa
	+c61iA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrtau4s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:44:27 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b502255651so222367757b3.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 22:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796280267; cv=none;
        d=google.com; s=arc-20260327;
        b=kEjzIiUnkF+FNcJD8yJ9NvCFSODvnPWhmNLGaWZu77Lu+w76oNic33qMWar0CPBTTj
         R7g9e6pnkcUZKxKrUZYeW+uvDR0g017cARSV2C18ykDcuKpvQG1B9td4Bki8vUnCfSTN
         JSKb0gCm7q8LNScoEMBO5a1YbZ84A828rk+lFBa1F2WYvyGeQKynIY55XDzgfTtZmGdl
         XsApNwb/EG9Rs1czQ7dBVPo8Q5apa4xVE0CK2fnzHhi6jzrzYCOyLWgy8SM/Z1OnPULr
         XgQCJUTS/Oz6GavlTA0wgRFkN7UcdQ8RKk4KzCrjMZXlDowCELKXASnScTjjG2HbpJVi
         FuBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        fh=z2C7PhFk9CJq0woo8vlL619On5hVXSl8HEoEETqe46M=;
        b=LWVMKF1bbE78KyqflaocCFlCvLDha1pwZvE9FFRg1W9yP0bOydum3mTBUzNid7+dgG
         fEVeVMljn5zTZuxZ49gE+lsfq66WfU8zYnJ36zkSpnfUIvKS6l9rH2JuCy7fHEYuOxnM
         IklZdlS/Eq4JEl5shtb6zBBwSRhTgF6EW3Jb/mFCjgUFJxVXD6mOe4PNzXJ39rcEbFQ0
         e4aCJRc5bKtkh2LBtMP8sQiuRF2jQPgcHJ8D+9D/pDd0YghkMnaviV8aktVQF3WIO1d0
         vyGjsFC2XByFBy8Ys+mlggZGXE6rjts/81jq+PQSavNpo+Ow6905RCUCO+OlW8gouqBf
         5dPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796280267; x=1796885067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=HvrKxyZHA8P8bdq0+U2HFT5aidZbS2leDlusFjk9LOvIVyNcxjz2oCytXuykxEIQRJ
         ytfQNre4TjINJH8BpPqBPkFabhLoL48nqd2UGbTRIFOKH+XEOVtiPYSwFznfsfYu978h
         Lu+qYDJhSMCktu5P+IbZcIsNoV+zQ3WzYTQfMLMwwMASRlOAy3GpUqmtlZKViiR7mLfb
         CFyzwcpdHhuN1074jHIaoR7ItD6OXpqOgmjmCAXYXHQM3TKlyuVMh8LFN9viyl2JsYjx
         8jSwBehWEDsuol/2gtgpe3yWfTbZxGxhdYowC57QASdIjkLHjq1Tr2KKV3jnoNGs08UR
         4ISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280267; x=1796885067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=mQEQpWzBKZPdZxmY30Si/oWghBe5JNZ4H8R9ae7n2YAQfaSd9S9h2ZxP9m/jexUKgv
         syvUNIguv0CQIP2WdMmg63uUu44rNa0IlIdSl5pgZ+5RFHOTLbqnrDecABcNh0LuBQPj
         prc/F9opZ5g0e8uwXXVkEJmLpGdUqgGhUL2RDTFSbC89KhVI36DgcIBgeLIjrqVtcz4H
         OpCD5zyI0QaGMdz2Z1+jLSnAJawmFDoao6gLtZJSKoy4yZWjxtSuU+MLfYCsKIhje5ZN
         A0ZGwu90kwBK3hYssXh3QthBMcBQQtO+yIrXF0EZZteAfVFQC5ZHR9o1xrJWacV+Y1jU
         zpQA==
X-Forwarded-Encrypted: i=1; AL+hErEnNDY5cjJ6awG+z/oLuv7CviGGoeTPIC5v2ZgqlQ+IUNlTgdsRZQIR7MvbgFumm8da22xziZ1XKW5M@vger.kernel.org
X-Gm-Message-State: APuU4Z+TzHXX++nmwAozPzhdqRZXq3YElcpcj0lcfL2uk8LP4e6Cz2LF
	mcu7MXWCh4HE0ZkZpVefiw7rEsRtD6LCx+GtET9efqpz8wCq/AdyxPfWZlncT8AeZyZoRP001+s
	q2dgEXmLq7sFj/Mo4rDYpUiTCCsbKTBABey76sjmiBscshoAaszulsTtEf5RUt2TgVgGcQlpch7
	Hs6MUHDykJ5EK9jq6LZ5SAnLTwtzG4D0ThV9CgqOMxufTPJLI=
X-Gm-Gg: AZFdTZc+NfoVAcSC2AJLseRojs+2xIOIW0iLd5AVkBQLDH/5YfSFb1Im2UzDEt2qazd
	0VuvA26kA3MSgkBsi83sAct7oQv0w7kFiJneSwCbHWhI6bYLALb9d1Hmn54RH5u6dvYNR1TCNvI
	O40C4XdOiwvU203MsJniYPdaZTGnlFa67q8yIsNHYssmrFa33EDBCgZtiS4w==
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id 956f58d0204a3-67e8a56393cmr6062430d50.156.1796280266876;
        Wed, 02 Dec 2026 22:44:26 -0800 (PST)
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id
 956f58d0204a3-67e8a56393cmr6062408d50.156.1796280266444; Wed, 02 Dec 2026
 22:44:26 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
In-Reply-To: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
From: Sumit Garg <sumit.garg@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:14:15 +0530
X-Gm-Features: Aa3M54pCcydkJ-vKt-pZjD57HrWz73ChIvZIpjgfLRVnzhpN5FP4g04TvlGSzD0
Message-ID: <CAGptzHOqYRK9c4iQTzX9rpwWuiy2u84CUwOtC=jSSg3_FS7L-A@mail.gmail.com>
Subject: Re: [PATCH v10] media: qcom: Pass proper PAS ID to set_remote_state API
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, bod@kernel.org
Cc: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        robin.clark@oss.qualcomm.com, sean@poorly.run,
        akhilpo@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, vikash.garodia@oss.qualcomm.com,
        mchehab@kernel.org, elder@kernel.org, andrew+netdev@lunn.ch,
        davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
        jjohnson@kernel.org, mathieu.poirier@linaro.org,
        trilokkumar.soni@oss.qualcomm.com, mukesh.ojha@oss.qualcomm.com,
        pavan.kondeti@oss.qualcomm.com, jorge.ramirez@oss.qualcomm.com,
        tonyh@qti.qualcomm.com, vignesh.viswanathan@oss.qualcomm.com,
        srinivas.kandagatla@oss.qualcomm.com,
        amirreza.zarrabi@oss.qualcomm.com, jenswi@kernel.org,
        op-tee@lists.trustedfirmware.org, apurupa@qti.qualcomm.com,
        skare@qti.qualcomm.com, linux-kernel@vger.kernel.org,
        gourav.kumar@oss.qualcomm.com, Eric Dumazet <edumazet@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Tm9YG6unjgzFd-aZHioA8l54w0vCa4vO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX6oqOKR03taiU
 +xLCsMx1p+uM2pCXyvEVa9lOXI1n27u6COXZ97DqI6wctPQW+R2nlyZmkWXxeYW42VU8siklI2n
 Bsbbg6W8xdI+QQKaBKd7zv7XIvOkSBo=
X-Proofpoint-ORIG-GUID: Tm9YG6unjgzFd-aZHioA8l54w0vCa4vO
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b110fcb cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iTN_uy6KaVb--KMa9i0A:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX3tfRrnTCQ9Z1
 NIVw1CcFjVMGq2HTB4fKCqH2cP8xcWiHtvS8bU7ZpKD7bGBpUUBHeWJDUbGWCD9xVejbVg0Z3rv
 D84ZKhNaJr3qpstG11hRtarT7X7PUPo+oezJfTLP36giXa7Bs90v4W2AVGkFQwF5wNpox26iTHx
 eIRrHofPucPZsxOILd1LoLg7suoIM/po86/QuBYygkHwUOz/PZ6pukAMLlLiSXuGG7p3QMD/lLI
 7Xgq32LaDMWd6QPHdKrUM1PzCVJtwDFrgtod5QSjilCJAVQDYqy79445zCO+8IunisX4NxOsQ0/
 UkVM7rDNRWYDm+P5YyF4SL7+Mgb6513sOuTN5pfnJ2fQa6w0oAyvw/tgbYPj+zpobeDU6y+bzMN
 cDHd0p45p+vE5ONFHU6mzknzWymKBbu70FUnTj+BNCLxNqkgZXuKZH97z2vdfN1HxSSyshgaBpp
 mX4flRwlDO7nMar51xw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030026

Hi Bryan,

On Tue, Oct 27, 2026 at 5:32=E2=80=AFPM Sumit Garg <sumit.garg@kernel.org> =
wrote:
>
> From: Sumit Garg <sumit.garg@oss.qualcomm.com>
>
> As per testing the SCM backend just ignores it while OP-TEE makes
> use of it to for proper book keeping purpose.
>
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Tested-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com> # Lemans
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> ---
> Changes in v10:
> - Resent standalone, as all the earlier patches of the series are merged.
> - Link to v9: https://lore.kernel.org/all/20260702115835.167602-11-sumit.=
garg@kernel.org/
> ---
>  drivers/media/platform/qcom/iris/iris_firmware.c | 2 +-
>  drivers/media/platform/qcom/venus/firmware.c     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>

This small patch has missed multiple release cycles and not been
picked up. Are you fine for Bjorn to pick it up via qcom tree instead?

-Sumit

> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/m=
edia/platform/qcom/iris/iris_firmware.c
> index 21f57d37da18..ed2bd0e83797 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -262,5 +262,5 @@ int iris_fw_unload(struct iris_core *core)
>
>  int iris_set_hw_state(struct iris_core *core, bool resume)
>  {
> -       return qcom_pas_set_remote_state(resume, 0);
> +       return qcom_pas_set_remote_state(resume, IRIS_PAS_ID);
>  }
> diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media=
/platform/qcom/venus/firmware.c
> index 3a38ff985822..3c0727ea137d 100644
> --- a/drivers/media/platform/qcom/venus/firmware.c
> +++ b/drivers/media/platform/qcom/venus/firmware.c
> @@ -59,7 +59,7 @@ int venus_set_hw_state(struct venus_core *core, bool re=
sume)
>         int ret;
>
>         if (core->use_tz) {
> -               ret =3D qcom_pas_set_remote_state(resume, 0);
> +               ret =3D qcom_pas_set_remote_state(resume, VENUS_PAS_ID);
>                 if (resume && ret =3D=3D -EINVAL)
>                         ret =3D 0;
>                 return ret;
>
> ---
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> change-id: 20261027-pas-id-media-7cc70fc5716f
>
> Best regards,
> --
> Sumit Garg <sumit.garg@oss.qualcomm.com>
>
