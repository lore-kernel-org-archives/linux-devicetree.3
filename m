Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647669;
	b=QvT8YmHz88T/PJ5zGb/9gOANDk1CkrpqWqzfImAtm+jJ0xIVB+8wW0ehdt1k1UIgT/8p
	 hXhQcimdYAqZTvGQ6Dx3GLt7iufPA+RPsgY9OEok4MOzq0d5WPhk/Jb5mcgPOFUXPfrpw
	 BLsxpbvFI2DGHf74qQY+B2vxfvoahtzFyhHEiE6qDHJoPsQaAMAuhBz9EfsSiTO+Qb+CK
	 XtJqkPoY4oIF1FRNchrRl5sa825WSUBYo7NLo+uOU4UrpUP2ZvBFjRRB7BGrpH75VVikn
	 SJvpmCBzxoYXjAJNrr9QS0E/OQ+6R00CMoJCSNYo05QeM2SKGB/hHPPg2mjFYFYQmsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647669;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=;
	b=pzttKoJU/FQLMzR7qdznLv0dkNIbhH74x5PZxyeF5atLF7MpuqMtLu+xP6p/ZRFqpp00
	 pXDfRu91sYTzSUBeHN4YhSpH1Y6br+IwB+7nq2te8IAZvvs6CQKQ7zJrKtHLIlIqTPag2
	 n7yNAgyjdoPcN4oNxfvq9Zblli8E8HJLHuZvML5Pu2eq+rbuYyx2U/6unPJxa4O3t9UWL
	 KLcz+LE9ALj7Lt4QHDHh9CdQ1rUzPyNjIVHIN1kPupajd1rjl5U1IFl7FQ71K4bb5/Roq
	 GghfAKXXIRkhD9H6aaXxrSNXa5i16aozYS/htaUpibXua2acCAm2Mwrc2FHqk4lorjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOwklNQQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wgjv2Ti9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A14E606A6AF
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A14E606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOwklNQQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wgjv2Ti9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7be840467
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 12:47:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=; b=YOwklNQQiB+n0S2j
	wYGGpaxLASW0WD2yzleQS//QPKaztTFTQ6YERH4YOnL4YCKc6DpS7zeQRDcjsLMC
	+ReMZr+noI1c9Ht989QeS4Efx1r+S/aCJXP7hOt3ZFNFl76LbkRCNfnwZH6xwee9
	XvmNdN/OTsUUjQsFyTE0MQl4CSD/QT/9hUTJoS+NtmLMmYf+2P2QeaNNfkSiP3io
	X58Y/hrhemBL2SJk3FNFytgYckIoEfawDZ+yt+imfaS22G0tTH+WDpA9i7eZsKMu
	broWVC8oGrhDsIXArxH8+eMksOOIxNsCjtWDAPxO43yz0/vdUq9URZaTKED9uVIN
	H934nw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hmj0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:47:41 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53657d237ddso5661571cf.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647661; x=1797252461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=;
        b=Wgjv2Ti98AvO3rX03Gdz8Ekmr6rMStbOxskG3vEoqlXf4paw0PXfuIGG0SmJxGUuTR
         LouVJOzv3cPqEdQOKadJZjFU65DYiPclieWHrIMALANnFR+FK8ncpQp7OQdH3en+CCYX
         XdmyVljLE/Cdtiqi5LjprKfvpHrJPtlZ1KxCVgjlA6szGKhjlwe90pf7MIDtT3T6T+Zu
         yF2XZMr8dS0t/9RI2FjJVmf3YyInirktpgQxFSPsDiM4BMMjPyC2bWx6ctsdEnxQqta9
         e1np3wFwD9EGiD2v/RWKC0heqbwBCuayFs3xRimaVFzn7mBdWrNOoAKUxnhSQ0dmO0S3
         1r8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647661; x=1797252461;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1MSEG8JkhAzozWD6SVH4nWHZP5fn3X46iyGSVqLPQs=;
        b=HG3iHnFZjpB0IcU44TM6yhlICnLnWD6ZRSRmIs9nklpBX+TzsFKBsALgAyYJaI4Rr6
         6v5sERPWxdizjkvD6zI8+FCRdEdbgl8BNotP2VTWDiTOyccmj1vebJhYsAcMck/utLtZ
         MnjGq7KG3HrQn4FrwDPnbhp22bs5KC25o/TZznyyCB2tG9aAu8uMJ/o+9ACvz2sBsvYc
         ThR2LHNTnd3/U6clabUFYH/4plLpEi3CaGtbBTVNGRza9bO7ce00W2z8ytybpZcKqP4V
         S69sXTT+3iDHhXYWSSiCkzmtPSbeuhzlgUP4SXPms3Vy/b+9FqhzCO/pc39dvSxLEBXl
         AnAQ==
X-Forwarded-Encrypted: i=1; AL+hErG8QlTorjK994gS5KpcCOSEZcyYsJ2F1EPm1MIUkDQqP2c5bVrAr0lhuhlju8ZPzHhyzZD5x/J6Et3l@vger.kernel.org
X-Gm-Message-State: APuU4Z/vES1FoqaJobWEeBQMLSImh6otiWuDp2qNXq52Rwgwi49R212h
	pZ7QE/0q/6zrhHBNV4NaJL0wTNibNxvgM5/TMnLDQxS1RpIwmdEn4hCdiWs1YHFxfdHlfTSqASw
	AEVofExhaJRBayFRlGiz1YC/y4R5VsN09TkcYMiP3bh3L1cQFbCl6tCStBkP/8Lcq
X-Gm-Gg: AZFdTZfXDFqf44aSi54hBi6JNb3mVXKzSA5TRoo0y4kpyM/bOaz4288mnDZsoHZAVcn
	8/TBFVUh4TTmZ/Tdk7PQ7qM94cRkLdie7SNHGaVPdHFl17PgmKKhqSYXwELV5zzeNYqIVpV1mTy
	sEbnU1uwQ8LQrnOtKoLwk04ndsUTtu197Nqh05XDFOxDLF0+KBhFIgXU5ba14pDUKlfL/JECC4l
	kRfH9dxyRL/xd7iYvai0YCt1S9Pod7LgeyQdabIpexZtj0W7v1fgYHnkk16kyY0/PWj+PYfvFFz
	MAi/jO3GUKe1LagGrKVRidHOnflhKLF3M6vDFJcYgq87CnoilLOH1Kq2pey6wkEPQjfoTRUk37V
	hp+Hoiw1Simskcz/WZPnd166/GtNz5DYmZdhxPkt+NHRomT6Ilxf6URKMUL53Prwg9wAaaw==
X-Received: by 2002:ac8:45d4:0:b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e464b4e3cmr124350201cf.5.1796647661077;
        Mon, 07 Dec 2026 04:47:41 -0800 (PST)
X-Received: by 2002:ac8:45d4:0:b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e464b4e3cmr124349831cf.5.1796647660617;
        Mon, 07 Dec 2026 04:47:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb4461sm3349013a12.3.2026.12.07.04.47.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:47:39 -0800 (PST)
Message-ID: <ee0cf0f4-0bb8-4b8b-8098-2ef909b85e01@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:47:37 +0100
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
Subject: Re: [PATCH v5 04/11] soc: qcom: ubwc: Add config for Molokai
To: venkat.yadlapati@yahoo.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-4-144801dfad7f@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128-molokai-soc-v5-4-144801dfad7f@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX0f8XJBg3ZeND
 E2+BQCNud9mDZ68q/ZL1d+IBZ0ik8m+gp6ourzAFf8E36ORbA+dbg8HIol/emaoLHjGmqtG63hH
 2BkfASorobn+L0W24jpPoQ/47zn4XrxFuptWtwx/EEcMqKFbnXEA4dMaydKKeBSaL9bt9dhHCqA
 aZYpljipmTT2wg5OJ7UTCLFp7WWwgR0TAfsdiW7b35pU5mUmZLjHkyE2Up7jGJkZrp9O8Miw2b4
 0ZfBtBRMF496++RLmHRkTAaJNkU1wLTqY9qDZNGdTUwkTgm1rKc/j4PQDxXOcr31tqa/aU21spl
 oxpYtin8Mg4eg3pXNUIKZxPqFhYAgl4eBMIMVEetUJR7idMV9yb5w2Ke9iJAduuBsS9ptsdSnu1
 YvTvNQnf7J4kD0WtCHkF1erLMUkbwEXjMtZQJI1B8ZcnkHtpZPN4oKkzuOSF5hoBAdMfVygtzHA
 UDOwhyfTCrOF/gBk+VQ==
X-Proofpoint-ORIG-GUID: kD0WJJZtGAjtu1xjNBAKM1N5jcj4b_uE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX4WRIuReg0DAB
 iazf1vQpXYFCwOQ5FM3YBEYDoPkI0Nx8WI/K+HZt4A6RX5IG7A4BpH+WoWANyU5BSPWI0wi4iyX
 ibmNOXgLcBY+Q/OmLJcTshOkHcH2BSs=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16aaed cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=LMVXKorAoj-YyckZlecA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: kD0WJJZtGAjtu1xjNBAKM1N5jcj4b_uE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 7:39 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Molokai (SM8845) uses UBWC 6.0 with a highest bank bit of 16, like
> Kaanapali. Without an entry, the display subsystem fails to probe on
> Molokai based devices.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
