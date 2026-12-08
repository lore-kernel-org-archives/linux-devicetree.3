Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728751;
	b=JGhHY5acLfM53E3f7ik4QAs4MlTq4YK6lL4rvqczcgGPEO7yofH///suZBhZQao5OLnh
	 YyPeUx/QiGDfBKmuThriQS0vhODFnHmiYA5c+IS8XdOZ/0dr+O6OCjxsWkXO6Lvb5aPUD
	 +em5+K6qOzG+6XQkOO03njjIXjGeMz3x3SfVG8Vc89n7JHk9Qybo926THJg3a8IYbRLVu
	 +ClUsUEMKu9KzG+gdJcC4t6PMwccRLbZQBMhMmnH+7jSkLtmRfB68u8zA7FvpWqLcMrBI
	 TazxwwS2mcHPv6QVwjKnd1zaHvoTWl1bSzuzXTCFr354F7ccTeJ4vj0x6s31/lMlrtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bNl828+hL4Fx7KLf17ynn1K/upf4CrvpzWoghL3Hq6Y=;
	b=XN/uqTZT1so/xFMx1xHFCQZBo5cp1j7og4VWBak0OYpY6CEJ6AfBdOuxuEmQkcyPiKhI
	 rQAAADCMGWjUOQo4brA0iBIWuJ2TR79CsP7DsXyayZclwILRysQ4apC5k48DZK/ACf41t
	 7zES1c3EPEKmJOjC6lLuFEDX30+yvh0kV2Lce+vRABb5E4AYqIl3w9RKOCzgKsmsw8toI
	 mY1jwpCTc11Ox7FFK1xyohngwdN1dgJXOIKl8r1Wtisi/9v9j7FiKLRsO/ZawJDbtx2sF
	 xWlcdgGoz7cNgY5VFvghv6/nCEPr52SgaXX9LhTqQ8q2gsH62/qj67b43Q29Uls2OLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AEllfB8n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCi6Vr9t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C97C606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C97C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AEllfB8n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCi6Vr9t
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887Jxd2872498
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:19:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bNl828+hL4Fx7KLf17ynn1K/
	upf4CrvpzWoghL3Hq6Y=; b=AEllfB8nRZux3oe7F/JNnLnzTIavh5ApcbWMFCLb
	HrV6VplgUTS+Tlg+S6BtSCGuTRwV77EFq7xzgJ2keiZ88JsbXi5gJ3+CWkuf+v6h
	Q4/1URYQgaYfTvj6flicTHPEJPSGt8my4fOJIgmXWoUSqqTVeBSLnYJcn82vVk3C
	5IB/905by/MVfZbaY27xW6MzGPDTNWRTIc0yxzIb2+6vHju5B0EsWlAvsu2Zt4mW
	cFrpb1pHucxbHKJWBhkHJrdOTrqkt6AQw84UJUVmHkeO/JAEZlWj06DkZ2B2Jl+H
	V5bWfwoUKXstx4ZuCRE+xV5NwCs3HMlDvoUG8783i62ExA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8nr0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:19:09 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db196d1845so1746366137.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728749; x=1797333549; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bNl828+hL4Fx7KLf17ynn1K/upf4CrvpzWoghL3Hq6Y=;
        b=iCi6Vr9tboqtx84Rn6VeXi9cxnu3wafen4dHOmCVLUn5CgM+NhlzZovE8QCspf+lvj
         d2dpFXcVxczmonJOugPh9Fv7/lxJAMoBmz1flUnao/+/uKJxVfrvRlXDrR/Hu+4+GWAb
         zMyWm73pzcY8gR+ptVLiOut7tL9bfsVLXcKbKicoLak18FykrDEKbrdkgb68GbZ5cDAi
         rCmULLZg/kKMUFTdO3mkLEEYOK2EfxDBI76+9OHjWyX/Hr2nyO5Rfl4k973v3aOkAfVu
         QtBTcbEER+UIhz6FnvL/CqOAsMidfmO7d9OnfqEVfFPHn0zB/NvsIDDt+YXbvixIgZ3p
         P/+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728749; x=1797333549;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bNl828+hL4Fx7KLf17ynn1K/upf4CrvpzWoghL3Hq6Y=;
        b=HWKGDpd+RPuI2/akSkN3EX5MP2r9Q59UC5aMwMpZYZvCVRji7obSofk6OAcetzqUW6
         QtGPopCmLXM2sspJa6z7+4VPJ9HfuqjsynFTabgwE8bkmPdVU6O3+9J+FcnLnQyxurTC
         8LcHtAeOlUrPLr3STPd9NwZrboPfu1IFvcX1K1KEXTEkP8/Li7brLBE1gQToQyjRJFEw
         hX91+FLTxpHui56bz3nwR68wh2uWoctPO9gMFzeif3X2tx9Gwrcu/DKOE36lS93xpL2d
         YvviWCwCbVNRxkVpH+Yg5FJWWnfsWo+dGXZuWzFqDR/xSuYBR5UOzfFZXZ8UJ2bgmutC
         6/dg==
X-Forwarded-Encrypted: i=1; AL+hErFyBVPPIbCp49Rmb/5xO108ranhQO71W2D8F3D40qIpXDc+HG39UAbN4an1W55NCYAn2orXlVO+//CT@vger.kernel.org
X-Gm-Message-State: AB4q+uHmYnbjS6fiCaj3eIp3npnItmUAvrkb5IS2EeDi20pjIs4PYdfw
	B8/M1YipI77DKtavxZQiTHPW8iVGJy+3q0Vs6bY0IacBJd9PYSbyzdWTXneWv9sSo+sP3K4GKHR
	Akbq9QVekrLtlzfDlcjTqd/VD0zzGUmigWVZNrsmpFzrM8uXlHAFE+y85llnho9nqMM4FI+qP
X-Gm-Gg: AZFdTZe9M4aVblJMv/+Xuj3v5k/cQql5LIxgBFdwGQLRPvMdpz2XYZl5FhW/Fti1rVx
	ElNHvo66fhIEH32mUd5gLV0rIlSr2u/q7j1KQEYgp0ifj0RraPC+QuRtSwIHRnhzk7ls2+1dJZ9
	HHlNldzDqQVUtnzblyH8G+4Dq5R8fY0F/CdDlHRX+4GbDpW5kfiqqDEawsDjogDL5VTSil6NCKB
	OhZrDDUt8V8QDUqc+T4fifOUn0Y1/PDhYaIF8XSZnnoZf5o1XIpdY4xMouqrpLtGUbfiw6bzKR0
	fL1FJLjt0OE/TDBcy47ZpPtQnZrT9iejy651hlLNzSoR9XDYM/dbb+9ky2QXuNLYhEJ8qh7dgB9
	J9Sd8ckqutA7rhV8N16kBg0nOzjWRPMQDZMxlEgWRFduaMUwIAPKrmG2ALSwJ
X-Received: by 2002:a05:6102:6b0a:b0:7db:1890:ba70 with SMTP id ada2fe7eead31-7db1890c0c6mr6283594137.9.1796728749027;
        Tue, 08 Dec 2026 03:19:09 -0800 (PST)
X-Received: by 2002:a05:6102:6b0a:b0:7db:1890:ba70 with SMTP id ada2fe7eead31-7db1890c0c6mr6283568137.9.1796728748412;
        Tue, 08 Dec 2026 03:19:08 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e27sm29566098f8f.21.2026.12.08.03.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:19:07 -0800 (PST)
Date: Tue, 8 Dec 2026 13:19:06 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera
 3.3V regulator and CAM1 pinctrl
Message-ID: <an6zfnptzaqs3jvka7fdtxkcxxafhfcgrh2f3k4wrqheomjin2@hf6sqgt4wdet>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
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
In-Reply-To: <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: XY93wg7H1eNGRD6Htg8WdgRgh6Eli7qp
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e7ad cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=OO9A-ilKZZ42odHBnCwA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXw+pPmSvJqqcl
 xHNQOBfXVkO3PftEcL21SICPAJHbN278qQTigFR8DT0/LBSrA3idld7V58H905PEr98DCwlBYUw
 rVrbC0Adt++7HG3rtRL2KHBePRkeu9A=
X-Proofpoint-GUID: XY93wg7H1eNGRD6Htg8WdgRgh6Eli7qp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX4QHsQlFRW6s2
 bKeFWO/UBAWmROvzpc6W/ZJlTgPvWyMz8ngbCMiv7dkYZS106OABAsnNnV5Y4yVMtd18TAWyATs
 /nZk2OqQL9/fP8y8ZEU4+b9y2SvXAr4nPlONLdYAU+LYvSZTcNTEkEW2WOLHNRu1XbZyjcmOxXV
 DgJP+FMKSyuF4LUcr8Du7yTJwvoMwBq50KreGwGgP0o/u97ddk3Q7ptQpw4pSxiEffiHv+r/ak4
 pX3TLOR6EbXHPU7SYTZmNzgnH20oAp4kb9Yt92+DN7NjtS16flXrvgabROz3fRzz75Z0DZw1Ph/
 AZhNUi+dfiFoGt/fsfhMXGt+ZRj+vgHDM0JvSX71k860ZyUqX2JjcTg/Sfh20I+2KS5xTgd77HY
 OlVcW7rKFBUEN+eskxKpH8DdrOVNK0xx3H4/vkPLCTxWlvhuc5sGhUxUSRLOkzakq5cWafj19AO
 fOQjExpTm55ouiXUTrQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 18:23:55, Wenmeng Liu wrote:
> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
> pin state, and add the CAM1 reset pin state, so that camera module
> overlays can reference them.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
