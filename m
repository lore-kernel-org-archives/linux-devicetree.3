Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848412;
	b=sVG4SHrv1SmtNDAQ8+rXVZBhna83P7O6XiOPp62nWJrNLh7xjXcswekZtxXayFVvpSaI
	 HctGm6ZBCnXkdvuV7tIdCv/OAzXTKATIHv7mCjTxVLAxbG23mLsPZQDe2i8A1VJyOv1L7
	 XZg0ujYEW48+j36JK2yZQ2mEFemIBJKdNs4bWSlHtvt1ZJPhTy44WtQyBzqdoxt7I1+Z/
	 Ln7iujVIjSrwzZ/O4ea8nDMXlcaNRa3MlBkb6Lr65MJvyoQR9nHm4QrlN3gPVV+PUG2A7
	 i3hJ35oS8RyNPKWTuy2FHP78ImNDBTKB5jtvOeNvjtV7sFUOOVTCyZDjcsd0J5Cvt5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=;
	b=2J52yUpS5EzBwW081BVU4RV8n1h00qPm51iH7qLyV37pWhkJKya+NagFQSZAvBMUX3YW
	 8gVoWDrb1u8ir51qTowoyxx15t2qCzVAhnANBstnTttFzzuylamEoq6cZUroXPnCPCdZl
	 tWPQQnNSxikIlBO0VFUPqPbBLfm04E+pddBnohvwD+4hG7INydV1k/PYnBQvBUUqX7JEL
	 WGHjKF2Mt3XmT3kO8sltw+AzdxJLIP9+bd/kW0qKpRmSb36sVbOpRwkfYezPCwsIN+IwT
	 Qog2Mk4OZm+BKplOI7LW59hr6DZXL6A8tq4M58oGovpfafE3qdwPZKuCl1Y5CpwrDFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzBTRvHd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TD7aFqxQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C67E606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C67E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzBTRvHd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TD7aFqxQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nhaw2695733
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:20:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=; b=KzBTRvHdAPLbIual
	mINHZ2yXGAd3W+kegGD+M2V+1QrLH3nVFs8Lv81pVtQeUZvHnJKuO/pVRxM3Ar8A
	0l7XNxbgUCigpts+oOWIk/a1UjHfq/5dffUILjSasmsrSMvCmM2JQY6TQ6HarR7E
	CkekTYCvzp6GcjoUTnLWP8ul6kPhiFn+K+dRu9VCoTuzwI3h2VOr6yvLARNNVSIi
	wUcWdn5OxnciOYu0JxSlauoIcI8aSnL/fAVcSFlHVtCpruoeKz+PrormtOiHDjOC
	34gznD2cvYfcb0Az93VNHUR2HvKaBpUC2vcGTk6U5o0KmAn9wn8Myv99AOOVLPHd
	VhoJ7Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrs94-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:20:10 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e8dbc494bso122538585a.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848410; x=1798453210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=;
        b=TD7aFqxQvCtvX2cvNdwBOjqmmmQxsmGY0MBvtcukS7CQ+PN37ffSzJaRFvvpvsSVjo
         iOxTTmIIGLMzjI/qQl2s/QApjSJJOmgFZMmaXI4zT720tYTPG0smr2PU3NbnJbbOt86K
         oZVHjzLK3HdSnZx/omEoRFx6OjTUkSH8kqoFj/8MU2loJ2ZWhGC7LsN0mhpj3jT0YXtU
         NCRXHID0EmPnGCZ9uNCG3egL1S0nSPvNHLQvuAvJ8PJYMtpB97owIz8LQVunUh41Lyit
         Vc7DBQeu2/ubXiK043LtNMXKQKMUUi3VKTgyt4UMfsRjrLIRLwsbAmOZQzVFXHhLKyd/
         0DcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848410; x=1798453210;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/RBJaTUsu86hlQqzlyu1XYN++SMo8R1x1qD+mZq6d+M=;
        b=rpMHDSLj45W40uFXnUr3PBCbyL24fsGJmhBUHjbrVB69BYT2m1LlZ7aqqs8Z/k5yl1
         Nn323DQLnLjA9tTkR44YwNIGYdlHgQkdkqnGEkz2lI9NCMhd4YJn65wmvw4Wmvfti8KE
         7cd5BnhE/bWOorzVuTpKIXEZsjF68FjnX5TDfVj3IHX7DYBbfB61X+ef14cdJhFwdhqV
         KSxIW7m9453IxIN58VCAfGw+1Cwxwu0gPsAXlWcKRuk1TAEgu/zpDWWsq8irNUN2dV1S
         JLEonr+lyYjHtLoUE8lDwfUjz6NiBSfEJd0NunTpU5z6uQ1yLR58iNDJD8/QtV+wt2wk
         B6og==
X-Forwarded-Encrypted: i=1; AL+hErGIDTwOZsmpAu3qMGoc+YGQuEKY2T7KEAIH8LQIiShi05JojVqMeD4Yy4mVCfsaHv3++Lba9Zu5rDNv@vger.kernel.org
X-Gm-Message-State: AB4q+uFP/k+6UHF+5dwhCTc/bLCxq7G1iyIMZ0rY9r+4xgyMEPUocPi5
	GZOFwnm7eG6sKHJ0Ob+waQsrzcSE2K/nLI3moq7lYe7HTX/ugc841+omNdig34sM3F6SQuddSdl
	EH6T8lYdZD5TmPieUe6pDAoIYBCg9aEqWAywIXLx6PYvII9wXxjsKaGkWwrn/Egaw
X-Gm-Gg: AZFdTZeoXZB+1Ou0hCh6Rhq+IRaq65RWbjvAejMZMdwvbef0OjBFVZIGezvuHQBQqaB
	KNMQe40EgdVhFYpufZ7DuhlIEguE3D5oIZnPzIjwRe1ErAbKrS4zdEtwDvwksTzipdJ3vZhAL71
	QDX9r6gI1dSG+vmeQILd7snzpbj4ZMtZF3CaApFrJjNluSXIJ/i7Uq0C3LFoCZUCkpl6HM5pc7N
	0w74dWNsXAVca7K8e5hVmMqX9pU85vICBGgtIXTpwazOS/RDKpi3O58ur7boLp5V7/ZKcQ2B9jl
	3klbEJi3JhIanJgrNAYgtrlSZjA+syg8h0gjFckC2tkrGU67ATCB23u3/jhQmYE0UCfKLLPLq4M
	5tvfaDfZ/pIB/+07gvfoO1+iGDrqGcVbICQ1GPq76s3CIFty3AU6J5iQoCbhQ4UgEPVC/cnyFhh
	7HGvnveg==
X-Received: by 2002:ad4:5cee:0:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-9246edc1409mr160475986d6.4.1797848409705;
        Mon, 21 Dec 2026 02:20:09 -0800 (PST)
X-Received: by 2002:ad4:5cee:0:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-9246edc1409mr160475376d6.4.1797848409206;
        Mon, 21 Dec 2026 02:20:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c8eb6sm161280966b.22.2026.12.21.02.20.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:20:08 -0800 (PST)
Message-ID: <34f33e82-4700-43b7-98d6-a4b99bfeb9e2@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:20:04 +0100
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
Subject: Re: [PATCH v2 2/9] media: venus: add a bandwidth table for MSM8996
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
 <20261219-fix-8996-venus-v2-2-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-2-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: CdYXXIRwGWvYCTRjOZEM1bhW1MuLw0ET
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX4rCV66S4ZBoU
 xOajCiCY1drsIKitrLwM6wzUwlMjXY2hjeu4g4vmmey6zASIgequ5pbx777DABQPBwuHUNKQb0H
 ZzaZnFtPnCjcS2m6NlyVuOqJf/4PhiE=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28fd5a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=-i4dUb4qX26E9a3rkJQA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: CdYXXIRwGWvYCTRjOZEM1bhW1MuLw0ET
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX6QfneraW9EqT
 75jO0fkObJOkUFwEy7sBRSH0m4MnrkoUIDxBL0XvBHSfjDqGeLzJ08g/OAxvHI+76TPr44cY1r5
 2YCDMvnOSkTAPBmImO9B4S7GVvNsqOsmY0OWS7QdnLARgdyBDCDVv7tXJxYomQWsbl2vcv6R6Ah
 rLD3d0dc1qG9mJTdkZsKEsN9OBjbTQnUUfP2x7W+JJUoCvfowGprTcxQdfcguknC5hI+QywyS3O
 imTcH31i/zvURyV5cbC4NObzeiVy/K8XnC2K1pZFLb6FRfxSW+kJ2IHi++nc+VHO4dZqk+nbJ1M
 5ZkGmfy6TlDg5AF7hyH3GqkSfHID7GRuLZaTQ6/nfwUio5R8jB1wH4KadnReEK34LRpnEyBqD15
 irvC+vNOuhYeEN9Ma/IuYlDWZuLomVP1ymTEqFvbCel6reY+fpsPQfbpKkR1Q6FcXl8QFdxQi/N
 0/zwOpWoBmN3a5YmMaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

On 12/19/26 12:13 PM, Dmitry Baryshkov wrote:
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
> of the existing sdm845 table to within 2%.  Like downstream, which clamps
> every venus-ddr vote to qcom,bus-range-kbps = <1000 3388000>, values
> above 3388000 are capped at that maximum.
> 
> No encoder table is added: the governor's encoder model does not produce
> usable numbers at 4K with the VMEM size set to zero, and an absent table
> leaves encoding exactly as it behaves today.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
