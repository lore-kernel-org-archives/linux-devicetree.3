Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515952;
	b=eVgwAzLK5d/Y8O7l3oggQUe/cu5e8TibyPFkbvd+fDDAwKOjbrylRpeWt/kGYbiuoMJI
	 s9rU0E4olB5fGcK06V9pg5FIi2RkQSukzGR+VaJcM9NQKfyYJejNFNp7k3w+m2jmZhUd1
	 U0uHSZGlT9kzTLi0MZEAknGwp1b3FZKk1Xnst+jpcuX9ixEWfIwwDNdhYFi+OdpeBuYBq
	 w/4jtQtqvlkeqoqYYhF/GNDYK5hMz03yxisX5msvpusfTyd1rkaBtL0hZozvDL79Tsbxi
	 +BOVOocld/gJygObCo7+k82LhJY5BI9TCSSr8nqhNRWTQxh5AwgahKt49lVa6LRMFYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Cbo2fwTw5DTIvJ0Yt2TfdScAJBTeQgitfZfjCdazOJE=;
	b=ys8o8kenJRJ/KTDCbtXzQwBsnA7A+jbMn+ruibjNWGY7MfSxJdmE5yKUFR32wD8TPSxb
	 gKwePdTtRwpGA33zBAy42dXNqLEGSrFQvsupZ2epc6Z0NnFfcwY8mySJBfTRZ3EkYXe9+
	 zjx07ezBrcBSMntqfGujRJMCaehoXHI6k2Nr64Mp3xIa563zcpc2ulmC6005N0Bo3jEpR
	 48h7SeXnJE90Sp1DrhdWHe2pdQfjyLf4Hw7GlX7vFpAI6x3916iZFHZux0cKPG+1RiD5X
	 JrhrVtNTKiRzh1ml0a/o6k6bOf0Gm2esLO8uhOK8z5C/J2faC/5/ZWwG7Wyn8MEeNPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KFO7PkmU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWQCkyZd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3D6606A333
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3D6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KFO7PkmU;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWQCkyZd
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQqdw4090880
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:59:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Cbo2fwTw5DTIvJ0Yt2TfdScAJBTeQgitfZfjCdazOJE=; b=KFO7PkmUjC6/hJHS
	dEKVbv2F4WVy9ZFi9v6tvS5hNiXWC6+M88GiwweF2tMgp7Lmt0ITmhinhK1Qu59s
	D6wT7bJJlUmAALHTNTgbw16aBA7Zctvf74JEOuKO+l0Ay45x18O0Mi/7hJ9KJU1H
	xXIg3ahE2vDlRlfLs6ZV/Qf5qw1zuqbJl/WolQYtdKuPVInB85CX1JliMaFqo+0w
	q5kwbu20YW7LKobXnAg4F9sT9keacox1111o3KP+NlLIHL+R3UCAkthVu57XYrWp
	uL1zOfvqGuaz/VIz5HcF59imI4qRVJAEbe2COKtRwwgdtM/mQJjZWcHMKK7+/nMm
	bTUlKA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8x8y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:59:04 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso26504137.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515943; x=1798120743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cbo2fwTw5DTIvJ0Yt2TfdScAJBTeQgitfZfjCdazOJE=;
        b=FWQCkyZdeTFf6Pn0H/6Q3OBK1yd803rO0afVpakrTQZKN9HUmmSldAjMupmpfKJv22
         CWPRmMtmNmCOtq8zQvNirm+ZDJhmoiL6C3+Bj2wy7gNvnTnEzlvJggieNkJA3PhF+YJ2
         QpafPgWxBmDV2/YZyAoViopx90Oie07ldOfmdSsQJUFBmSuTcbOcOAfHMugWqQxgGyLL
         73mqVb6QNOugwHn6FJZZ6y0kZjHO8ASCtgVTk3giXtbisPbqqWl0TASQ72RrVL9BxSpG
         aRFNvDo4EHDgAXHBvoXJicF87pfyFnWOUlFirtn9PgtvygS0DGvqBx3PSm5boYxGFuRI
         Qmlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515943; x=1798120743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cbo2fwTw5DTIvJ0Yt2TfdScAJBTeQgitfZfjCdazOJE=;
        b=idn3XkiBhhvrhwIGfu6hkOWLQIJrHNkeMx0SpIPOVzH8iE7/CYCLInw7unjA7nZMBn
         GqlqYmnPb34ek9n5nGd02UVNksgvf6H3YpJ/90ALYzJhvDLEx4mJz/lDlr2dg1S0sSoO
         h4gIIAd3C7YeaPfQlWvV0NyAFxx+IdSm48Hpy0setnlmL/5GvX8w79v0RK+gKGdZjkk4
         niC1Ycm3i+7d63NkIBhHs1fL08bT3fJL744j7zl0DEZhPVRbpk6XhSU3gByrej4yQi+f
         WI4Tal401ja+35Eys3z28N4x4vMKRymB9jH1aeroaHMv+PtWF6+qDUL9cxhsQvQuZqc3
         wKlg==
X-Forwarded-Encrypted: i=1; AL+hErFt5VK23rdEdfvbp/l5Ah+RM59qkcHbgaso0d0DxZECpyJLAxMCFWWnX1OtXoGMEzqI28ayGaYYK197@vger.kernel.org
X-Gm-Message-State: AB4q+uHBK9nMizPGdxWc57+Jtt7ldTdwaiMxUUPHHHEVBbXATqaj8MgK
	TGAm6owBByNr2Ze36iqogcgQHYt/jZoI6arz9pRvqzruv+pIzg38mib8XNhE+LMj+n3HJeuObOg
	nNI1UONPAARCyXj9HQPk7s+hBcYkdhhpZ0SssRDlsiD0yJLdozKUcUkcNDVoZj8XP
X-Gm-Gg: AZFdTZc9G9zN481wf0Lpcm4giy937geGKpz/Flg9lLzL7a14RU2seZeAdSzcEuTJrxz
	EbYaAiNOQlmybBRrL7QQHw1Ptnoac+w6SCG68BNpQhKEp10HI/jUkIexCjWDc0Lch6MCQ1jFaRc
	rA+PwEHS30qMeVxZD1D3Ly5LwUnjF84rm2TiqP+CDsHhYJqi+i2t7kZRucqhWaN1boP6WLKHgec
	4ApWd4wSqSIEXxKT5qIbsR1MC2slC1xfL5ynXcyRdTF+oHnwQmRbxEGJMHqpZxJUAwyYTurS6JG
	CQynro2863iuqJjcB2tWv2Z9paU8BYJLpbWr2kHYNwaMgFqW6ourpkSlZ8M5YtRZLcpyTHzlvIr
	MkYqISTJp/o/JprVIGtYnTYXmXwYNJaHoq03F4wpQBNVx40yT3LShlty0rIZC0Zqyn4aL2KAC5P
	RBdA4jOA==
X-Received: by 2002:a05:6102:cf:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7dd6c1cb688mr631738137.3.1797515943360;
        Thu, 17 Dec 2026 05:59:03 -0800 (PST)
X-Received: by 2002:a05:6102:cf:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7dd6c1cb688mr631729137.3.1797515942875;
        Thu, 17 Dec 2026 05:59:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e7asm2862470a12.7.2026.12.17.05.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:59:02 -0800 (PST)
Message-ID: <388b58c1-dbee-47d5-9500-7280ec3413a8@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:58:58 +0100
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
Subject: Re: [PATCH 2/7] media: venus: add a bandwidth table for MSM8996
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
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-2-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-2-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23eaa8 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=SX-As-Oi-6HoLnfUIzoA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: On91dvdvQbtNbP0_YEPE8VLcbgoPBcgH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfXzsq7YhTiynbX
 HKqvPtgnd8HUPBWxmeURG4KVTmpESZkcNTUx4kCnFgcuprqDNgSuze/T7AvQdkNsJPX42Q5GwbX
 e457Y6WeiXbZ/4Lz8XoGxqRJASPTaZo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX4mHC4CT+SdYP
 C1fgdLsg7cD2q0Lle/rysGYD8L+JnXsB6XiOxKiKY3IVj32mhOJLgbhgOAnTWaME0YZW/lEu5Qh
 xvOxKA85vUPTqHfo5yVURV9tJb/pSjhdtdfFtJJux8c90zNs+hdqrvXmph0KXngPqgcikpVxLIu
 7w8eyv3wyN1wTwIUugB9cDPwgTX9FB85NU2MiSSeHVtCux3VzUN9a+x6ciIPAZ8LnBIpQGqGj+X
 u9zN4zxJEP48pncp747URCiR+v4y6dlpwzPc6HRBIKvbD5MuXxYFhxKVnEwILr5lxB3kLQh5oJg
 1/GrGTNhydmz7Ptsf2MHS/fboDea4+7TlIQ18Nifbvg80zqE802QYvvbg60h5qjwUOkJOkGcJI0
 cEHiKvypcdXARFtia6e2As5NWZgZedjdGObKdBzIj5nqN6jrPg9ZPz3VmhWoRP4OTUdyzcBa9C+
 5L8Ld1S310GWuymSIqg==
X-Proofpoint-GUID: On91dvdvQbtNbP0_YEPE8VLcbgoPBcgH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170055

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> MSM8996 has no bandwidth table, so mbs_to_bw() never produces a value and
> load_scale_bw() falls back to its kbps_to_icc(1000) floor for every load.
> That floor is not merely low, it is a regression against the vote the
> driver has already made: venus_runtime_resume() requests
> kbps_to_icc(20000) and the first venus_pm_load_scale() of a session -
> called from vdec_start_capture() just before decoding starts - drops the
> "video-mem" path back to a twentieth of that, where it stays for the
> whole session.  A 4096x2304 decode therefore runs with 1000 kbps voted.
> 
> Add a decoder bandwidth table.  The values were computed by running the
> downstream msm-vidc-ddr dynamic bus governor
> (drivers/media/platform/msm/vidc/governors/msm_vidc_dyn_gov.c from the
> msm-3.18 vendor tree, which is the tree matching this SoC) over the
> operating points below.  Two adjustments were made for upstream: the
> model's hardcoded 512 kB of VMEM was set to zero, because upstream has no
> VMEM driver for MSM8996 and so cannot offload reference traffic on-chip,
> and the DPB/OPB split was described as the driver actually configures it
> - a UBWC DPB with a linear OPB above 1920x1088 and a single linear buffer
> below.  As a cross-check the same harness reproduces the 1920x1088 rows
> of the existing sdm845 table to within 2%.
> 
> No encoder table is added: the governor's encoder model does not produce
> usable numbers at 4K with the VMEM size set to zero, and an absent table
> leaves encoding exactly as it behaves today.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/venus/core.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
> index ffd77236e367..ea2de71ebf8f 100644
> --- a/drivers/media/platform/qcom/venus/core.c
> +++ b/drivers/media/platform/qcom/venus/core.c
> @@ -800,6 +800,13 @@ static const struct freq_tbl msm8996_freq_table[] = {
>  	{  108000,  75000000 },	/* 720p @ 30 */
>  };
>  
> +static const struct bw_tbl msm8996_bw_table_dec[] = {
> +	{ 2073600, 5368000, 0, 6845000, 0 },	/* 4096x2160@60 */
> +	{ 1036800, 2711000, 0, 3450000, 0 },	/* 4096x2160@30 */
> +	{  489600, 1292000, 0, 1412000, 0 },	/* 1920x1088@60 */
> +	{  244800,  658000, 0,  717000, 0 },	/* 1920x1088@30 */
> +};

Looking at msm-3.18, my clanker suggests:

{ 2073600, 3388000, 0, 3388000, 0 },	/* 4096x2160@60, clamped to venus-ddr max */

Konrad
