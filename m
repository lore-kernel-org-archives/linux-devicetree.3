Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547387;
	b=PfpWzo0Yjc1ELq0VG1RJQZKCvE3HvqfzjnLD96ykBnxVlgVqUVksuULQhxRgQ/6PvF/U
	 u5YzAw747jIhDZ9YzUeFjswfIVCZRN/vQGb7QSTCUYi3OkXXC2JvWG6ST//RqZUISuWO9
	 /txso+4Sf1qJAbVQJZozWryaq7TkwdNTY9GEZvsuSaHWVXN+95AbEcaacpcdsqst3ROCZ
	 dJrU58424sI5XCqM11WQTexeCdPbKiC5OD4bjJXm1SdFGyohsPCXFzahl11lYAvnkYodL
	 2di4QxL1bspbpsuZz+psW3JJefqfSaz5ukvnuoRHEYR2QnG8SviPK+zK1/T1q/5Voyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547387;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GEd33hIvbelymSnE6s3ELv8xLBNwBfcAPkn1NM5eMrA=;
	b=fcUlSHzC74wybyJT7dNUHdcI6HvzILxL8rssh1nK8e8JcGXMubd3nWrefWvw74S8Ri+d
	 m26CSWZ4N5++zVfYo9N9yxbNx6ylpYfKs7V6WILRZtpB2MuQgIEtXRSz/PYGLdTfPezR/
	 39MXKp2EAzWZ6oi52ysxDLO2H5gPCch+eN44dcPVh6RTv4hR5b8aomeAUXXPNtGG+UPSt
	 k6cx5PxCRWFsMwX6NFohUoaK1QWa0ZUPmhZOR/LzEJlBN2i7wiZ41X61IBaQ0hgm+Zu9/
	 6+w/r6ijr6JfHBK/4pSRBf4yXxlgyfC/+T65ZDj97YBvPaJdu06lgljUUEznuesL7Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GKO7buiI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SxB8mEGk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F59606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GKO7buiI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SxB8mEGk
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBl1Yt3794970
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:29:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GEd33hIvbelymSnE6s3ELv8xLBNwBfcAPkn1NM5eMrA=; b=GKO7buiIdYGjzFzz
	NfA31D/SvHvj/udL6GeUfc9Se+XNwCZP7XoCYNNnlcHD0vYvlT7K8UnzYDWzHYl5
	R72FxrNWqS74MnHWXlvskM4QH1wTIfT/sqzHRZTuT+JbZW3wYgmcLukZc1wLahM9
	QsBNJFdFmHTng4vjsBOWfGeMm33UFnsd+azD6qtbEcMrdl/pjfq8fhhu+JsYv2+E
	GUbFzjFxBMbQz2LfcJe7wszft91Qze0pAiTsktT77bAQ17FmQ09YCBE2v4TPeSee
	7GAKO/CcY82hfLtNFxxQrixrhBUcBuGTyg3rS0GpA4OR9RgrEb8hqtde9IypgNnW
	miX68w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kp8rys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:29:45 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f82255c3ecso21912345ad.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798547385; x=1799152185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GEd33hIvbelymSnE6s3ELv8xLBNwBfcAPkn1NM5eMrA=;
        b=SxB8mEGkJ6q9sgQMix3OloVgZ9Tiz34QNHs8UnD+mXB7BK1rgdMKplu1iYgEU4eaEI
         0JZmalMYVuBwRxdOP3eEbnZnS0A2Z2Xt/eCTGNuK8MxYNzvuTrwXxBuNs8Dgv2hl4FCC
         Hl0qAnQ6z7mIwNBKP35yR3WFOx19s4Ymjsu26e/Z6dK5h9FnLbWr96SKCBx2z5etsaH0
         ZvSp3vXSgDM1uregDaxoKRyxXTmr1cPRTXBC01Zp5h245DyLM33f9h9+Ga2R0c97qKb/
         t1mtX6+266or2CXe4sHYjRZWaegFSmPyOYhfs6KOq7pAx/p4xqnT3m/FOoG2nrUC+987
         uoaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547385; x=1799152185;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEd33hIvbelymSnE6s3ELv8xLBNwBfcAPkn1NM5eMrA=;
        b=A+zUzOWm89SNKgoL8fyB22TCpG2jGiyrxbk/sN5xXoUWW/ZmttCNOot9uOA+U0u4Lj
         RnPUtaE8M/59fzq6kRKOgT5XXv8nMmAspiOsQG36UD8VddGu5EhGD89QmlU4j/qc8pJ+
         HA1f0EK7P0ojlVqmD3bQevQdQp+VA+447Hva7MD6+D6afvoqv0/EQGyuqUXC/9eKQA2B
         0gjl1qAY/tB3YPEFeFJ1HLj9yRr3DU6goLlOdE8D0fzzcMIlTYrPGEXNI5pn14r8qyNp
         KWOdN2m9DfaX7uxMphKpXJfdFujnAXe5PSaBp1Cb3gqEMOS294nlMUe3BGU6p8Y/xApd
         cgMQ==
X-Forwarded-Encrypted: i=1; AL+hErFPovZ+lBLOz3arF1h7sBOyE3uq0APFgGc0TGm1eAS4kbi59WyLIv3jDdSCnXcONlHTBG90RXlhCQd6@vger.kernel.org
X-Gm-Message-State: AB4q+uHitz9VkSRT7UFgsjoVd7h7reaTO7awH/4GhlwIt1BP68H+8K6R
	CcKSdpBx7q9mcmyL0qRfD6UZrz3muhHcLex7HUvPN4L93m/qtH6BfGS6ztdxA5v/+UyeyIVB/Es
	SIRuwanTWl8ThUKy1vNVQThXMmleaPG9LF+9ynxnmX0491Z+7BfUAFi6p8hglK+K5
X-Gm-Gg: AZFdTZe0WkxTNWxK9Bot21c781NXyFQd25fTdffWm4glDqFmKlyYOwhmQdKXDWFKMri
	reqhSwXcVVzmLi8CjwDmImOpOfKBzh7JEMwN3rcUWNA1tCgJ813bRTqvxcoqUg7SQpItPTTVVhS
	ZKoQoY2dnC1CppN9mIYOoovbkUD++QSD7OC9ZvW1ACkob8nno6XZLf0IxAOJQXr++HbbKCNwCB0
	TXRKTdSM9Cessbp1DGW184L75Dfm8Cn7qEQRdQHPsGX/nvmw9b+p5NWdVfcqVRLPh7JaUCV9TFm
	eH3rv5tNSHOHDB4jK1eOC34qvBmRMq1w0bzroSxu52DeLSSPQaCmzrqjIUKpqIBWA0AYdvNkWix
	8WTty+DBIHx2skRJ9nSNSPOf8yqqUHasI0tfjU2spIKE7wkkYCahKHqxvuv7XZFLnqMRPVmo3WT
	+L9L+tcSezs/gwdehg
X-Received: by 2002:a17:903:234e:b0:2f7:41d6:7982 with SMTP id d9443c01a7336-2f772348dd8mr198406925ad.31.1798547385082;
        Tue, 29 Dec 2026 04:29:45 -0800 (PST)
X-Received: by 2002:a17:903:234e:b0:2f7:41d6:7982 with SMTP id d9443c01a7336-2f772348dd8mr198406755ad.31.1798547384583;
        Tue, 29 Dec 2026 04:29:44 -0800 (PST)
Received: from [10.218.25.112] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm88277805ad.15.2026.12.29.04.29.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:29:44 -0800 (PST)
Message-ID: <01d39246-56de-422f-ada0-feb07d7713d1@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 17:59:38 +0530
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
Subject: Re: [PATCH v7 5/5] arm64: dts: qcom: qdu1000: Add sdhc dll-presets
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
 <20261227-sdhci_dll_presets-v7-5-d1dce62f3ddd@oss.qualcomm.com>
Content-Language: en-US
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
In-Reply-To: <20261227-sdhci_dll_presets-v7-5-d1dce62f3ddd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: IxhFikrU2oIrutGH_cxEVgUQh-A8HTaP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfXygqTB2G2/WWv
 nvTKOjF+QfdWDHOTwLkCBCfAfteLL6gYq36JfHBukPgWy0P5B+6Rd7dl1NnHrzOKc5FBN1nSyls
 3vHTEVhmdRxAozQT6p73V0UeGRgsNvk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfXwXf5SI8Y/1FE
 TtbRUh9O3cqaDJQ2LHJY2x2I1u9PG07BMJUavOex11um8moxaBeGcnK5L4aV7RqYCRiMPPdvme7
 7gSYap5aIDa79NU+TrZhCASeTgp+E115WGFWtBStanqlpD0IYkf0Yvk2Z6jqG0G/d4dDD55f+Me
 s6xwYM71DcOsEcqBj4iSXKV5833tnaq6vAKWcSkl/aDZ9vzBrEwQ5ZMwfh4csiDnOpQjCg31K67
 iD0u6MXlzS3xLhcbwc1baPCOv7JDv9jvus0P88eoJPwPd/zlvojd5DKPxytXb8Pff34Y3YnKyyS
 eBE/r9OiWUBO1B3tUPgMZjsnaMfEdcCr5o26ex5hx1M2V7kwBczfHuj0u4Q8TYJn+hatzUKg9To
 e5UP56r+MvcDWi7RRRnzw0DHHUBaJBHlYjCd9AuzSKJYDLzj1utcCxDV+GNLX/2xe9JpaAAeA1k
 00Oz2pfHz27YXRVFO0A==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b33a7ba cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=e88PcRk9QC2XD5FQAZsA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: IxhFikrU2oIrutGH_cxEVgUQh-A8HTaP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290049



On 27-12-2026 01:08, Monish Chunara wrote:
> From: Ram Prakash Gupta <quic_rampraka@quicinc.com>
> 
> Add sdhc dll-presets for qdu1000 target.
> 
> Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
> Co-developed-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/qdu1000.dtsi | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qdu1000.dtsi b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
> index 30a18360ef2a..38c557bd2754 100644
> --- a/arch/arm64/boot/dts/qcom/qdu1000.dtsi
> +++ b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
> @@ -913,8 +913,8 @@ sdhc: mmc@8804000 {
>  
>  			bus-width = <8>;
>  
> -			qcom,dll-config = <0x0007642c>;
> -			qcom,ddr-config = <0x80040868>;
> +			qcom,dll-presets = <0x000f64ec 0x0 0x01 0x2c010800 0x80040868>,
> +					   <0x0007642c 0x0 0x10 0x2c010800 0x80040868>;
>  
>  			status = "disabled";
>  
> 
Hi Krzysztof,

As discussed before, this DT change was added for reference purpose. 
It would be sent separately after the current driver change is merged.

This one can be NACked or would be dropped from our end in the next version.

Thanks,
Monish
