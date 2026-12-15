Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334748;
	b=ld5l4tNtes3MrguXUoBsACjeFkBwEtj2TMUrd1tdcxWAvdHmSmmcT2RA7fP9aTSwghDf
	 mI8cWHr+WNLGwpvfwAhte2CJoLd+sruygNpg3Cm+z4OoGVVVz8F6DCDCt2oxg8nY6+qlw
	 bifbWvj7daMifGr5KP1DHXDn++xb4D15I6uD4pqcN1limgM1yBXwgicnX8JQydvJZkZAa
	 8feHa+Qd9dXWdm0ns6zE7AKX0Ofsj8f/LLZoWwUuDHPBZVNU5XENRySPSAPz3WlhxNIJ6
	 Nj2aRCvvNxb7t61VeKLTISqjXXwrNEkjUjnGBX9nwfpYucrLNU+txzsGhpDlTO9qAzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rVYgqPRxZ8F1xDIy7c7fVVEuxwm1sxP12P7M/HtyirI=;
	b=n+uimX5Pv4a7DcdJGeosAuhQDRTTJCBpWkYZBXb0esngMP6Cb0A4c2beQUEWpYddUnom
	 hVhefbhG0uKW+gkQ+QONB5XNShhXyzS/4a0j5lQyXVh5/bpyQUPKZuFnwvaarUrr9J/mP
	 MtLS/vwEjJ5WwtEV1O0vlFbb4a8WEZCL1ijdiv/w5x0omr3eaxfDVEDKCbFfzoxzMqLEe
	 r6FtikyZLJ4FCCvWhh0tGw6elOlmDXGxs5i2LXuBsdqdg53C+csUr/8i7NsPWzktrJOFt
	 vtEnhhqrbzHE5HUIcP/iabjg5GJ51vBHFfqfmLn0eb0uaNk2b+TfiZA154G3r4Eg9qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCf7mXiK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fyLhoSmF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FF8606A337
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0FF8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCf7mXiK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fyLhoSmF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8t0Bp2763027
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:39:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rVYgqPRxZ8F1xDIy7c7fVVEu
	xwm1sxP12P7M/HtyirI=; b=dCf7mXiKeQTEM4hrJ2hZBCgNu43tz2KpmXHQKuBU
	BF1r/MC8LigVK1p82TCa5GD3tDSaNnTPTBcKsuMpdk5jDoO2B6/WtZ/1gRDxMJ57
	2JV/LUTnLYimaSIHygU9rCQAC8a8/5C1CzJeATA6hUfHkmP+moxMQ8bkSYoIA4aD
	AdN9+EEpgiVd8wKHL3tUqIVOZqY52bFOhe21CmwxNmTl5HZyXTIjnWDgRHWnwG57
	6s9wH0E26J+jZaDrcNAgtpei0qhtdVEjt+xiwYF3zvJIBOgnKgM15WDosac4epl+
	KIQx2ziyEbyt7QrRkkN5EGszuzVCmFZkp5kfhhRBPl0ihw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sb447-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:39:06 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d53d0bd3dso8849511cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334746; x=1797939546; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rVYgqPRxZ8F1xDIy7c7fVVEuxwm1sxP12P7M/HtyirI=;
        b=fyLhoSmFDkw/fdqguevT2HI+WzxZSHR3r7dr4ZXQ/tYlrSj+6hkDJHStsxyBPVxIzV
         QCQf6bFZoD4z4J/DFqQWuwgLTU/qgOpBrcMP4bPII2Yijxo03AaIDojxlRKyKhmD/g63
         DaAQ8g2l1zXGvGFQLbMuro+GGkL3bRwgsRNh3uopoxc46Zmx4AtU8SrDNqe2aIINQhAU
         HTlIVqRNDHbjLMf2bmfmuufZc9G467gCkP6bnfXmo4Lo/RnzRRxw7wcg6Ogo/O0hprpl
         2y3UdPB5s+/kZtMwpKuWtvdt4srqmvOCJdReWyo3Z+yQcI+dMwQx3lE336JzfjpQ9Xr0
         6jmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334746; x=1797939546;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVYgqPRxZ8F1xDIy7c7fVVEuxwm1sxP12P7M/HtyirI=;
        b=XGFUU8UU0+w2SatSil/McuHeBWFMJtyT1HdpxKs7GeYazmVGRrICtKAdgwg4DGYTXj
         93ozuZdFClC6GyQy9jWq0xtZ5uXuvSpirYRYwUYS9ckRSTGT96LmnzoCcVDGu4QbFXe3
         v5Cjmmhvfx9hV0sFU7EfcWMoELo7ElG3jQwzkipkraOTtWIVtKd5yGmJnfnjTRp5cvMJ
         ewNAV9W4gcnFfKeXeRi7z9qnrN47xXhugIEMJFHSN0XpsODF7bOzMCDH/LpNcI56TReW
         ReOnOrK8amK/Nh78oUTkwJ6Di/3ceVNOQ/CNpjGTX+FaQyallFmPSzlYEGIKYFcSZOKq
         O62Q==
X-Forwarded-Encrypted: i=1; AL+hErEL6c4+t9xiO3jrjWTxs26oh0BMYyLSq1jLrQrVAPHol4kooRTQ5MWfyK6meIG9pVOe/IAJj7SEfS/V@vger.kernel.org
X-Gm-Message-State: AB4q+uFJcMTqGpv9Rkj/4HiVCyGr4xMQ5t+SEcaObxlALxJCDK11QjAr
	k5ZH+k9ZViyQQ/fqQFT1BIsXlsR8htpe5AcADSZPgK3bqNns1/N8dE+t47pb9fKZKzpV8KyiV1E
	rAKv8VjKdUcZ/BS09Xz1Q1k2ztjPFTqCc24TJnQ4ym4QPz7mFVjeeHwBhvDw7qQeb
X-Gm-Gg: AZFdTZfpFFG46EgSY0Yph8LC2H9jIZqLVJIHjPXqVeWSQi3ZA32QRxqJ+8cuJmLGK/m
	PvY3fvQwejpSW2JxoIAa50+D7DwpKKEBRmJ5GQrkGLoUazCcZrEVRNDMWzkxxsFLHxV3qn5N7C+
	ZPYDC75fC5iy6yUuHfPcXWp2teSP2OVqqoE4ohEui4H7qeuK3fIr+dgkRTGTWcCOSGVk5V6SP74
	cxT+m8rLLW8rjtIr1ItJRxe7KN015l5IeKta/Xd9rbmk9+Zzb+xa1sxAPma27hrSvrvlG8a6BMn
	WDJYUzSzECwldSlLiBcDu2mnIZ8Od7fxUDOXNJ3pq8UfAGuualZgQKxa4xBnUVtDtF4OeyaRH+E
	A2QY3rztZeinTdb1cKr0Sp2BkH1ePW3Qu88Yx973ZVWQAcxhfEd+aXoBmMZf+7Ht7wEPgHmpJ
X-Received: by 2002:a05:622a:3cf:b0:55e:6256:245f with SMTP id d75a77b69052e-5603002e1bfmr39345291cf.16.1797334745816;
        Tue, 15 Dec 2026 03:39:05 -0800 (PST)
X-Received: by 2002:a05:622a:3cf:b0:55e:6256:245f with SMTP id d75a77b69052e-5603002e1bfmr39345041cf.16.1797334745323;
        Tue, 15 Dec 2026 03:39:05 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm69420825e9.6.2026.12.15.03.39.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:39:04 -0800 (PST)
Date: Tue, 15 Dec 2026 13:39:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Rajendra Nayak <rajendra.nayak@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v6] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
Message-ID: <spbrrgnjqrxom7m65cmmq6de3cr4l2gihtxs6263i7ppwcb6ck@zrcwfatgsawr>
References: <20261215-mahua-surface-laptop-v6-1-5bf094f9e0df@oss.qualcomm.com>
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
In-Reply-To: <20261215-mahua-surface-laptop-v6-1-5bf094f9e0df@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX4mMtRk8GEDr0
 8oThEGTL6PdrZElNn9ciaQyMfZ6txK+BFWWjwXpXZfCGUng4SwYpTVpZKWCUFr9dqkmutqS+YOB
 BLTb+cwvvK2tso6cTfPoSGI4ZsqsIIg=
X-Proofpoint-GUID: QpN0GJVbYOuBeD5a8d9RpzlGsFu8DbYj
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2126da cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=953T4oCqX_Q_AHbvp-sA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: QpN0GJVbYOuBeD5a8d9RpzlGsFu8DbYj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX3YiMGZGRVFsf
 BrSxGTEGrNvtoH8rdFBPTGmq7Lk2Aikgxsb3T720CEwsxIQMLFdSNtJmgUsZzLuSKSoVw4DdBMU
 RKL0ulY0x2e2JKL3tNoPLxzZWVNEPsDOqvY/pVT8OkX/4HhD0GfjUfCzxJWT8ivsdsqsnO8+mdt
 5UQ/0JZGmGTycjxe1oD3r7g1M6RyvDTtrOJUp/lEmD6uCoN33j0v8EV50DwOGCdsnifDmcXuLP2
 6u32Ad2yrcl+lyy3ekslAK8Kfm47ZFbcshOcH3TZKE1f/DohzDlbZ/PZG5R1AsCUSRLefcobrO8
 37+4zLNtoz3gfFG0atthR9En16Y9VFelb7rr5ATRyrMKP5a1xAuOT/HSUeEghyWuFqgzWrdHfM+
 J0b67Ef95RLC7Ve9tzCikFR+vPNHuZtFP6zEMKtaXLQlepkvHFi04kYjLCmg30GEuCaHEc2woX7
 8zVs5mzHsPB+TmdiGHQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150046

On 26-12-15 02:18:36, Gopikrishna Garmidi wrote:
> Add support for the Microsoft Surface Laptop 13.8" 8th Edition, which is
> built on the Mahua SoC. Most of the board follows the Qualcomm reference
> design. The keyboard, fan and platform profile sit behind the Surface
> Aggregator Module on uart22, same as on the Surface Laptop 7.
> 
> What works:
> - internal eDP panel (link capped at HBR, see below)
> - both USB-C ports, data and charging
> - USB multiport controller behind the two PTN3222 eUSB2 redrivers
> - Wi-Fi and Bluetooth (WCN7850)
> - speakers (2x WSA8845) and the two DMICs
> - NVMe
> - keyboard, fan and platform profile via SAM
> - touchpad and touchscreen (HID over I2C)
> - lid switch
> - GPU and GMU
> 
> The eDP link is limited to HBR because HBR2 link training fails on the
> current eDP PHY driver. Once the pending PHY driver fixes land, a
> follow-up patch will lift the limit.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

LGTM, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
