Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639619;
	b=E1NWRWPu8jcEGiwr4gRhPbv2DuQ49dpifSe+81av8lpSd2qlDEXTZ1c8ucvKIkeufEk3
	 fvo6Lz+qHqTgyUw5RwmUftPxadH9fZBDVPJaq0JhFHpZOZ3Fgn1m+NpMPyuV0nXJ2vr+D
	 NstZoqwOAJgnfQG7lWesheCCYui+E/Hpl6cT0L0p2QUSlsOAl0VDvnKWo6Yj7cly5OH/X
	 e54Zc0xvbKMkxMafSyvebX44Y4pkwc5YNZF8OtxjMAPXB2ikt8RGjVRJ9oNqg5R67sk9K
	 dMnY48YV6kSXjvP3vdYSrKEQkQxHLW6mvZAKnszYMRXMPUmbP925paVgFyYDhw5BkjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BWRAP2UqP273JabUi1BLEU291HmqVMn6CgLZGfnz5N0=;
	b=0EM2ZQTlOv4+qImIpVEtXE2B3SCiej44lg6TYI9Mpi0gsg9NxTAMJNQN6kN3VC58h/Ea
	 U9OHOMJv7kYVg26y21KfzKtf/il8MdM7ar2X3Njsw34JXL24HtWhE50xPbxuQwB58w24t
	 NbaqCjhxFLN8rzFfEyhXdP5c0lzzHVSaugobDhOymDzXy43QlktjgKExsEFzSN741PrYr
	 SNYac1zNyq9cNjcu8oyEWdMbyrXjloJgTQ6JOBHGq0qlQWjyxSAM5qAepePdnjyQCWcvd
	 Gr4crEcHiWe1LPu392d3UGkT1CdgM+R4OImn7n3/Kmps+346s0/MCXHANhb/4HIZmOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IcODif77;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F8T3n39M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A0D606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IcODif77;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F8T3n39M
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQENc1408912
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:33:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BWRAP2UqP273JabUi1BLEU291HmqVMn6CgLZGfnz5N0=; b=IcODif77UIl8evcP
	4VJLUJ3pADrD21m1hL5SR0hugte3H63OttdMsXes95YgbRbm/HcOsd9LSCJteRzU
	poZkGdAsIA1O2CX110L3WHdBPZcoNEe7TFIrEcQbjSE0B1O3rP1YuH3pUMqIWF9w
	Tf90AlAbHBsh0mvZyzhsroMHW1wIgOYvo15/a/FHcuvq7+U9y251oCwY2JUhxXVq
	nm9m8AP7dMmm4GBePN63xAUJ4ACNNFrDWYrpiChI7dZ5WfXZHCMYVXFjCk/cQdZX
	Vklz4M60lNdji6umgBKnAOERVdK0x3pjZ1muVwPpi6IfMZ9TJ96hHPUiZXSZGtZX
	etnW/w==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvy1k1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:33:37 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921d23dcf98so9736686d6.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639617; x=1797244417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BWRAP2UqP273JabUi1BLEU291HmqVMn6CgLZGfnz5N0=;
        b=F8T3n39MbSl9axILISmWNzu7OpuCtdlWQScXT7528TNL/Xg7hzaOQgYdFOmOWOv58Z
         +LrKAHMBB4H8MznwpjmjLNWhFjqzvLp//BYTy7VHaJ0raHqLeuBx8aLxIKnCzmO7+zPX
         9GZjE3ghH1zhfMmFeeOK08DNNVKegcIibkTzOkpqzT8NpmI0oDncbVgOcAltgqb0lnuV
         LIdkB0WK0o6b9wRcJcS65nufkZRpYRzRbTLAg+/39/xvFAaT+rfdTTQEKJyAfxkIyiKD
         X+oAYA0l9WQmr5XWyYcUiaBCGoCFcD1XluKAivAUVIKP8xhZ+r4z2GhtMHCWdmmKL1f6
         gtUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639617; x=1797244417;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWRAP2UqP273JabUi1BLEU291HmqVMn6CgLZGfnz5N0=;
        b=ere+rgSGoutvJ1gDJ4MfsAZcP26pNEcA/34fcQ4LyXFn1RiwuDXebgl+USJbzxeJnu
         goVeQJKasmVsFyime0MPpM4fHITJk95RPzS1Y4RmW7DINiD3Pyzq3v9DdVdKODtZLbMx
         IHs6oe44yF1aOenJAheZFnjhFO6p0Mhlo5Zp8OzNkLdwsIGztSB03h3i/m4FeEeHk+g9
         MvQcID6oDxlDmHkGuDJthxTQzHd6Dp1K8/T4uIjX7PmrMwXLAhsVJ0QA02adZqm4L8nI
         f1kg0TzcJN0xO8tX9HD3PCgvLJv9DtyyiPDZpGcDGNhDDfgONl0hdmBMOizY9PXTIwB2
         dc8Q==
X-Forwarded-Encrypted: i=1; AL+hErGZWllWdzpqGaIhMK/jgcxyMEYK8ZXLIb7rWgVcDXvAzFgaAwhtCAUfow3Y/CfWAmC+v+scOv+adTl+@vger.kernel.org
X-Gm-Message-State: AB4q+uEIXcF3aLqYggQ5+cYJ8GM/aFu8nvEIOHVv3BtP0d1jSGFzbEq2
	RnPJ7OmAtP5aDo00Yk+Y/eQbKR7TJJWrJznM4gVorq7WzkDZus467pz4hcRBZ2fioYbARnSN16S
	S0LuPwXZ4K0YP82cQC4NB6IEDPdB8eDYSjBFT9M4IIbsW5D/Zz0h8jiTI9VlrNFRL
X-Gm-Gg: AZFdTZeiXc/rmEyaH+a/zDPnBmCTQ6c+GPcYk16PrrjC8X0rs2CJQThzBBxdiTGQHf5
	bO0lWl9lyKD4ZIk/JLgyysSf15mL0HHbig+7ilq2iuL+1eE/O8J4DBS/MJcNG8TiF8Ovl33GVBZ
	alrjndvrl40fKlq+DzbDTVEF0hdA/tD3+gcRd3ihH8S0UjTUvvkzIvwGL9wDORsQhen0jKNobEI
	cxgDp91TKNe5OIrVP1VDgXuEmEIgEzhTNtGbISzIhDjwPyonAi7C9eMr+8Hzgryn8jlCBEpqz1X
	LsYd6g4KqCUBgg1FasKUQgxOouk6T8JWQqhX/500Ni2BZ674BK3OTZlRxCAj1Cx4PL8UQFeWnJb
	+gYCXmRDjJbK+u38VRj66CfyS2wjj+RKiNzuDix149IX1zJTmeWnIEfZ+o4fPSxB62qK7PQ==
X-Received: by 2002:ad4:5c83:0:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-921efd19eb4mr158935606d6.2.1796639617171;
        Mon, 07 Dec 2026 02:33:37 -0800 (PST)
X-Received: by 2002:ad4:5c83:0:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-921efd19eb4mr158935336d6.2.1796639616594;
        Mon, 07 Dec 2026 02:33:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm410468166b.42.2026.12.07.02.33.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:33:35 -0800 (PST)
Message-ID: <74ceca21-8eab-42b0-b2de-01ed7d6930ca@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:33:33 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur-hp-omnibook-ultra-kg0xxx: Use
 glymur-cob.dtsi
To: Jason Pettit <jason.pettit@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261205-hp-omnibook-cob-v1-1-c0322be03d0c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205-hp-omnibook-cob-v1-1-c0322be03d0c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kiL6y6nVuXy8uHDf3U_n9ZKc1mKe9Nwq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX11om64X0LZWp
 qMUGP4/jbqndxpejBuqRZLAkh/kL2nX4MIY3l2nQKXjH9V2Bx4rJVcwAlLJhqYFzD/ojQl/OlnZ
 UcdVQJsTnVl+ZtgCU1zL/b7FtJe2uLy9hbQFEnrTiON4p7BI04nnFObNuvECbcO3k4vrpGBSWg9
 oT6LY3DKEqmcUStspojLLOAsEQ9uBdKIRxZuIsWFea3Y4wNENxy/nYRloVY63rQ2ynuIP4PP8BJ
 uohU6ZMmeaH3ea9+LbLWe6YhVEQOpFEsqhpg8sshzgN4HMrRJ6lA954ehCgWmRKYWuh9J6NoMEK
 jPFwW7P3INoVRgEuo2I/+Zs/1tGANkQUIkegbZOMeB12uEst5HKSHRwdNhn69+zENSUJKphvPwy
 +NA5gl2Wb67DtqGPoNr+CkC4o+EArt7uBGWka3lP0aXM8g7ezm/PS+ehG3H1FEgeciPI2SB09og
 rfZRf8sRkQHKai1wxuQ==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b168b81 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Ejzf7WZTi45c1e0Oy_0A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: kiL6y6nVuXy8uHDf3U_n9ZKc1mKe9Nwq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX/gt7mY/S+m81
 zwo6S2iLxyVnmNfEH7iSGwNBPsf4AAjuWCPdyjTCphfQZF90imk7OkuE9xrgbkBhEd2BBFdNWI8
 DWEqBiQEFK3xQhHukexpcdnJPsVWFVY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070031

On 12/5/26 7:59 PM, Jason Pettit wrote:
> The OmniBook Ultra 14-kg0xxx uses the compute-on-board PMIC and
> regulator layout described by glymur-cob.dtsi. Include it instead of
> glymur.dtsi and the individual PMIC dtsi files, and drop the board's
> own copies of the regulators and of the PHY, eUSB2 repeater and TCSR
> supplies it provides. This also replaces the board-local
> vreg_<ldo>_eN_<voltage> labels with the vreg_<ldo><pmic><bus> names
> used by glymur-cob.dtsi and the other Glymur boards.
> 
> This changes the following for this board, taking the values
> glymur-cob.dtsi settled on in commit 6fdce1f4a17b ("arm64: dts: qcom:
> Consolidate Glymur CoB power grid"):
> 
>  - vreg_l3c1 and vreg_l2c1 (pcie3 PHY) move from 936 mV to 952 mV and
>    from 1.2 V to 1.216 V; vreg_l2f0 (USB QMP PHY and TCSR refgen) moves
>    from 936 mV to 944 mV.
>  - vreg_l15b0 becomes always-on and vreg_l4c1 regulator-boot-on.
>  - The remaining CoB rails are registered, though unused by this board.
> 
> Tested on the OmniBook Ultra 14-kg0xxx: NVMe, Wi-Fi, Bluetooth, USB-C,
> display, GPU, audio and cameras work.
> 
> Signed-off-by: Jason Pettit <jason.pettit@oss.qualcomm.com>
> ---

As Sashiko points out, we can now drop the rpmh include

Konrad
