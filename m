Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848802;
	b=H9gBiiCowtMWkbLxbVivnTgVnu+Ubv8TiTTirfpxZJys9HPjFb7IQaxMvrz3s4JkL7F1
	 R8dvIv8PitBhISOxuYAES6eQTignx9rtvCyTOQXKSU8i06kIu1OXx5q+Mxljhgvuj2B08
	 Hs+q323IKWvBQUIvE+8CvxCp8fSaAGx/QyPya577amhbkwa5DJtChtNjmoTdA3DnUC4Qu
	 jLX3jAINJ5k7XtHXRNnsYX9h301LXYyTIg4sYKRo5iajCygn+MNXRUoYWTzyMhppGQqVc
	 PzmxzUi4diMe7Kx8ahr9XNLaTgEYOg/zp1SwHOpWdsC9LAUVFwsLqEKpmMx7571kWBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=;
	b=DZuB1+ZxcdfWhg5UXTmh0MUsAc/uN26QA9WgEfEcG4D17zuvTutKeCcqKbnIFzwy0eM4
	 gXJ3qg8ZT5Dp8BrrXMygRa/itacm/VBPssfrRCDM/BVYJ4VcIj5SAJopKUfj3pWBABQ97
	 Bf3wyizBjx2Due8/WVkgUgq5TUex9wYV6fdMPZllV7SU0hEt4wGCQIBVaPvp9wziajuTe
	 NM8B6pzZn9I5Ysy7bmk/kY5pb3fI9JDUf+OvbFoHluvhMYl4h8+q5zMntTw4CKIhlxvCP
	 BiaOHuYvHNV5v0ObG541l7AhdRM9Y50DCnZjVCKi4Hcah7LK4dEIra1gu1tHUCxj18A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dED6vbwu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FsLSZqRM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821E4606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821E4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dED6vbwu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FsLSZqRM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nfUo1058893
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:26:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=; b=dED6vbwuQysv878o
	26f8dZg97mgaivbw36c0ir5ShgVbuOALlT5mJYoJ3kRqjw62Vgw3MLXu9wjH0bnu
	mXGWScnDvS2uQVYpoyB8MPcHW8IIYauIKPbOccTAotwGGAw9/H6P5kB6PvKyMzYG
	CObR+v5LxRGJjwQ3PICOWvqe1PVDnr60YlAdfbxxc/1xjT6iUoqpWwUHtciJMxa4
	1IOSJYMT/9v8kQOBgsJsp3nhYXbirrCn6MuX9oakzcY9voBkppIlw888WQtCheP3
	pv9G2MgphswS2hrupn5P4CQv4fziiZZennjbAYPzbH+SKTZmMD9BM/A61Fy2pnPP
	OCquDg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx8ca0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:26:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b3ed724ecso140006485a.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848801; x=1798453601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=;
        b=FsLSZqRM7s31kGLnYMKqCfDZbw8b2FvWlDeLjiQhDsd91jcXoE1/cRzXR6otH8mk9C
         SbR0sMWuPtbsYrzcbioiVCqTmj2/pPZ3I5vJRjBNnxVhlL4OO0Mc8uTxLgCVr7N3Qbdv
         AIjEhTJNt+ntq8diZvK7soknNmr+3eZC+LtYxpJwCHPt4jwfKnB8mx33dSoikRFzO8qi
         M9CCiAB1RNeQ+r3TKAOJmw/xSyXutx+XbqaVwU43Ef29G9mIITciXmx2FJE/UuBiAAJ+
         dynta0qh13tyZNuiyrKX5QhdFpyZdvUtMNb7N2754kphq5eEm5AcEa4IzXoHElsoyiR8
         2SFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848801; x=1798453601;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJsdOQvB8/QWLE6snes6Ei4t5pEN7TiF/6YrSAGQsrM=;
        b=LP1NUnPQLTPAdPJ3g3eFcN6uWMPLlLsnFG189pLlabmi04Sssx0JMTrIid5VdY87K6
         x9979/98a2bOA3QX0cInkqsMUdN4SW1+LQENUXaY2KDQAsim5EDDVRdOx1xJEldTV/St
         6amEPyJzz2n8L/JKOi/GwtSQUhdLfl4rnPR+oVLoeUDa0a6r33Weka+Qj4gasWqrlV29
         yfFJNYFrwVcP+S7exENoo9QJPnaxf8J1DG2D9QJdr3fWdyLmTJikTnDvod8S1A3XNgXp
         YU3O0N4rRBiFWvlto8E06F0eBDvCcQ0qg1k/MwtQlxsV9tS3SNmF3voNb0JfRc1GsvKH
         yXTg==
X-Forwarded-Encrypted: i=1; AL+hErG502f3OKgMOsf3b0DOUCo3YTJ0vlaXMp7KylFrJUuNlqILozeU5c10q4TCPNg23TS2mynHYAiHpK2n@vger.kernel.org
X-Gm-Message-State: AB4q+uGOdxRQggq1vV59+kebpIcVTaarQp2w5xMgRs5O05Z9v5xDKj08
	ABB7hUSd19YwrEiUejEI+foaE0EJksA85+C2uC+dXUQu2qJXuVAgw+UpQviXvGlMtNTa72tkp8S
	eB/+aBAddp/lCtewsVNr+hiRZtxo6O8rP0GsJLcnTb+3im7f5rLY9CVbn/lIwb+Bi
X-Gm-Gg: AZFdTZfEBU7FzBeZYQHh0xiWuxsloL863VUcrHXI7WOjTBdT5H5BR5W1qeEMxi6BE3/
	aFz49c/4g+jaGCMSsIq2wStf9UeRtq6SgbPskTpcWpIXleBvsp3cBULSKZH5nC1ti/Vb+90HkcC
	/WXe8lJJDWJZq/N3cWuwEkMgr/lMRI1UucMKXgZaflV6Hszrp9F6f+FnFNbIn9Kt1Hyua+mUN5X
	rBNbV0qLYVpYAZGMCG5HAiu9sjQ9QvNgi080aijFCTnsfHnIaJ6LrYfDi0umnr7GkmmCF2GSEzV
	chTNkgtxUqSa3Qj4aAeZh4uShWk7VfDhABnrpLEJAQB6snBRc4kEqL31DpM16XXOFJtSASdkYbp
	IWdokK3TuiLZL+b62WZiMBv9RguWZXJE3yT4LMRWRxkCZozy06UxAzRtan8fOTJRfuG9Z4VS+K9
	qnggJswQ==
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr122281511cf.0.1797848800865;
        Mon, 21 Dec 2026 02:26:40 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr122281251cf.0.1797848800370;
        Mon, 21 Dec 2026 02:26:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm200789a12.21.2026.12.21.02.26.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:26:38 -0800 (PST)
Message-ID: <bd8ff62f-3bf7-4506-9bd5-553f2b9693c5@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:26:36 +0100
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
Subject: Re: [PATCH DNM v2 9/9] arm64: dts: qcom: msm8996: drop the assigned
 PLL rates
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-9-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-9-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX4S44VBrjTAiL
 uN3U0RaJyCFINKt++BYAd0d9MspvI509V+DYKF4duRJ/vK7Et8R33CjYLAQSYUIgn/Kq36XA3m/
 ZDSxqGvbjwM6V/QBqJ3sTJC99hyJHk8=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28fee1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=rWradBSKijr3mg8Xr78A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: oxTmg-RZ1TxIvMYsd7Z936vWmf2WK5NJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX7c0npzMZWCV/
 XqyXb1HQ+y7xcMtZtNYngafyvBBo/4F+AWwGIwsYTZNMVEtxT9GPa3cJPA/ie3kOcYbpLqyOIWQ
 3UfS9ubFIVV5rpU1eHOiJIo2Bqr6H/MnlqWrexU90BNBmjJUse+N4abdpvaM4JBYpjbqoQmx/oO
 imZMhPjBFF3pB6NUFlgkmvTjdcx4RWp0JnBGpST1YPUwbtL+99rI3Ku4ITtOhhic5+0DSMvYumu
 Zm4HFWqey0qj4VoTL0b+2phKeTSydf5RqdszeYCPk962ID+ADf2Hsll2wR/X5ti2NcV61+v/KD6
 GfJEVq54jKDArB7TV9CEOPAuhAZUUvmDRU5Xj01T+aWY1P+XBmv5+dW6EAjM13wSoVczc1cU4V0
 1s4+BgXA0PJfqSAZQ+CLxNBndEcLAdQEPU9qUUh4h80BRjcAErTHE7Ye5lWsldaqDkGoCxfUgGq
 x8NNbkZNNv9Bfqh+5/Q==
X-Proofpoint-ORIG-GUID: oxTmg-RZ1TxIvMYsd7Z936vWmf2WK5NJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027

On 12/19/26 12:14 PM, Dmitry Baryshkov wrote:
> The MMCC driver programs its PLLs at probe now, at the rates the mmcc
> node assigns, and MMPLL1 is set up by the bootloader, so the
> assigned-clock-rates are no longer needed.
> 
> Not to be merged together with this series: the clock patch must land
> first, older kernels still depend on these assignments.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
