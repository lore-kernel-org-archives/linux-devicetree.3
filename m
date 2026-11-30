Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032153;
	b=v/SdE92cicTouj2Q4aVU14yF54zJHOGuTKaur1FZZqGsG4AcAo2aaeisPPsQSmwwJtNk
	 9hFRflg/EEz3jGjhrqWC22MmOUQX1yk/pdmAwqgp4vUMCVti0KVKImQ7ieluk5FaDIfXk
	 EvgfFSRtcQHB+LFfuDHnymrTw4mjK6J5FJ5wLzt34PTZMd2SArN6YlQOuo39nf7Okdtw/
	 0JHtKNrhg3/gsaK5wclTotjukTkuSA1FYQnhtTYHMV0RCJYdtVSsHJqrgggykcdLgECPF
	 FsAjCntxjHtNDWGagBBCkVBJKW312iyOLw3vGeOO9FKsElQ2iVvLErV2KqmoRNdAZig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
	b=YqDu8XrC9tjCVOah6pSN/kZBE+vyt96O7jFN6YcAsiJ1MrqwFAzK+hXpxFwTc+f7Yt5u
	 2PRnRZVyPYf8jJPBxTNL5B5eW1h7CmWuq5gt+L4fgAy8vUAWsfj6TzYvZH06ctJSW5aRk
	 u1706/Dl3cAbOZ/lebwrorfOSpwJUL/XSuJjvJuSW+8O5XE/8V4qwx7yHfyxvU4+dwF0S
	 nz9PMm+tjBn/d2jHQxtdwOmeXaWtXbzPUrbvEvQUttLi8rlUnR9JNz+VNUanCVtOgqcPy
	 rOVe4JDR9cH6lK/ssomUvtethCjT/vyum6kzmRAfMBxXMlOLXt+Fqeae66JXWRwSogA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iC/xr+RO";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=diS4A+2g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE530606A32A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE530606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iC/xr+RO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=diS4A+2g
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VP1s1359259
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=; b=iC/xr+RObjiUFNs3
	Ahr+BvRXHxBroV1cE8p7jSMI4Rjts1OC2d1eXdd9zH5Uubh72AHMCuuyQgi3oRdu
	nJm/U//R2UpY0mQhewPFf2PNt5C8Vz03TBRe+vgxSHxn7a2SkP14EGIpbqoeNHRy
	CfZTlWbFR0Mv/FVzL1lfRS2p8hWw/+Xt65/IeVbapoLjkxtO5K96bfPE5F+cLVuI
	t9j5vsMY4NYtcd6xkG0jtci0J32+1icZrvdb+ZhLKeUpAnPiIXjG4Rgn+2zo5aiq
	tR0dVu8TTSE9Xm3lnqUz3jl2v/qr0iv+2hT0JQ483l+4B14mpTCLVQSq5kcGvPJl
	dvmfow==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89dkba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:12 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92137a593c3so13779906d6.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032151; x=1796636951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
        b=diS4A+2gQND3NTupJYcEgOA7eJZxD4xa+teOzdiEjEypHIjfUVs6Ja46tQOqls/d0M
         eCjZwms9ibmpZSCroT7iSMPYTL4Zg7ZF2D5vu3k6WQrx5ZQxHZz13VlhCqnvZ6vaDNUm
         2FCCpcyE4yxGtWBlnSQJ2dyqQ+3Q1VvVYA33ZKEvYAjohjtMCRzSzoXCiw/KpUyRtkHH
         GbaBnXUSYOwWK3gW+u52Kgjln42vq5xvM8lxL5xjSMxkywbcIbTYzVJI6L3zPaiC1ayO
         0s0fvF1LpEN+uzRmMomDG8jPwQdXy6JmIrLK0pj/tTsfOShUIAfAjYMfzuiW0LhAH8Kd
         Ugqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032151; x=1796636951;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
        b=jBH/SKjamVbdCMZcB8/fcktFC+8iMpROajiG78nP+nMjecBVqi25gpCzTElFovAGUW
         ceVaNUv54i7qLArVzaojc8uAL/PgD8RlMN1wVrelFiOCPQMfG2kXWZuJMmjVW4umFB9o
         sbcFqYcba+WSn80j0fPu3wCPXTxHogrMpjPmIUof297wqPM5LIYRvXO07YAxYA/2k2kX
         y+ydpEPd2M+Dnj04hKbjFfd1lKuzWHWvJizr4cJZ8VcSpNzmo44VUliDfe460ZXkq7RU
         4cXtieOSd3TW09zPPGPpZoOchO2cyvHNAXvst3IjXHITja4LI8Qnvf0dXnsaCDAU+GwH
         sBCw==
X-Forwarded-Encrypted: i=1; AL+hErF46gj8IO90+96aMuRXYuRn8of70ggnUpgQQHsYOO2TKt9PcTihsDQtwcIV9iNTb/azYkXtiVyiexJy@vger.kernel.org
X-Gm-Message-State: APuU4Z80pmNSeVRrynvPIS3uC65ujIT63SaoYvVwzaHEyF0Xm7XbLq+K
	x0H+DWk89xWhqogvEv5G/iH+9g+PGfkYPVd0LCjflqgGZmHkGxSH2ux3PMNGfele7PfR7Pxykhs
	nH6/1Dox9sqE+pHpiOWsFkEs3Ip7BTXtSDhbrqZTQxDx06QDV74DGX0RO0N+fyjV7
X-Gm-Gg: AZFdTZfaE5i8E72jMeOeYk2z1F5mM4YQhQsMalvlJ8NBLA7HFNOy0PWMvPL6DKoWgOw
	oue1eZT60064GDcvD4AW3XpSC/lHh/dcCb/wjeiyAWiMI7JuFh8Zv0cttrAYtzfpJJUzugUfUtt
	juuAGfa26Y8qtICD9tkMGEDWGVNgrmsIOpTlKPriJ8L7lfxE8nsrjjJO70RzV0h5Yqc5jeekQl2
	AcOUMsaxb/bRN5RpueGYq9Kln6vci7vQ3bOSAr64aPvw1lYnTSSsVOE/ZJS7Q9+6h3DWrdUjjMj
	gP/ddnoudHqPcu7G6u4jBh/JZnOjweKLDJuXZSPGl2aaHhE0e5xYVAXxnsWLliAXk4cPWJ6NC8L
	XHr1brzL6D2m5/zFZgw+2opgJvHcQH2HkEOOrS+G6v55xMEx8h3qkoGxKhTfia+LXKz8n2pY=
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1218947885a.3.1796032150986;
        Mon, 30 Nov 2026 01:49:10 -0800 (PST)
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1218944385a.3.1796032150587;
        Mon, 30 Nov 2026 01:49:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:09 -0800 (PST)
Message-ID: <28d5703d-8e29-4864-b06c-ccb240c4cff0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:07 +0100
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
Subject: Re: [PATCH RESEND v4 04/20] arm64: dts: qcom: lemans: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-4-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-4-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: CEmvqAjjVN0_MrO_OAO9h2WiNRUWAnmp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXwqncTMHZnk2Y
 2nrDgStX04b4Wz5z0L4BmMn6IVNa7YHfyup694J+s3GIIjQMLRWruentPoAcWb8h1g19a4c2lx1
 LK/ZMDmMZVBJ5yg103cqHDwXSaYWMFA=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d4698 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Rb4spO3wO8GJKjlRkwMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXzLt/aradI9QU
 UTKDqWNcJqJL2QnU2BiJmPbjvYtmKrUnrvnfr/qYRu2MUIcz7qgc/ZRNKwI1D3fldgQttKmbGOz
 o9c/GCItgIaaoJd8RVpvBZtNOiBJmOVQRo2LdF/IUqgmogrQP+X51pv2P8X4Hhp4Y45aACav9MY
 SgqJ10ACfTbJmb7Io4s+5ms/zK9t8eGZ0Z8ISv9INfn1YJCPCj/40dwVYj8Gv5guVtcZj+zi5AK
 pZCKQEnTI234YnYX7vYDXmO4Mor6/oT2ROpQvrNwGoX1kI8OguGGlIuwJYWjxp3rMHB+osqQyJT
 WNpXOmLmLf9ST+wW60+IgUJcyxUqLfAmtlgostrKeaCML40NLuISrIELzxeXR5d9cXVOlRJN5Oj
 nYR9vIq8/Ff9FkVrPLCezavBEBScC4foztAkWurVDW2FS2KRbeMmiEg60w3DilQhcWBCYbCge8s
 L0sUF4GooSpH6Xhs20w==
X-Proofpoint-GUID: CEmvqAjjVN0_MrO_OAO9h2WiNRUWAnmp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Lemans platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
