Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052890;
	b=XZB9EnqRrIx5jDV2p5+9sGg3Jhkw3xN+n2Zu1awiWSGPtr7IUxoH1pIzRl/JeVMDITds
	 OocQjKP+hrw+YTX7H0faIgBkhpWFqmJ7mEoKpulA+AGoz9hdcP+W7BqIObFGcGNKh4lzS
	 UTdWFn6h1TgB+gcw4QfwnCkxQ7ZUivibijvNUWw6Icefei4WSmvdSdSZRwR1wKXq9LSxa
	 5SIWhkwSqzFm+jymmysi9UpbCABK5YH+Q1MmJ6lCLG45BY4YrPWTdvW/z8gHLwot9Sa6V
	 PBMqaTbJffbP4F/ErWvLmmzZLLGv4GFmQnawwfGDtKEnwzs8lYCg+JjxTsZbSCmVqIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=;
	b=epbx0LLW3sgElXr1G0Tk+ajmtBQAcqtX4ufHfqIL92RyqrJt3F3GgIgoFAca64MUT3QH
	 KJppgmz1aWq5aT8lj+Jj7BK1c41+9wiugDQ0DZLaacdqK4jN88r99OZW7ADEv+aoXJKCP
	 sVeEhAW33TWrlrbbKmAE8+BPwZAlyd/D8Lh5hND+D1/VaKn8HWn2hNKf9KyFQjGU2dhBF
	 +SManfmMtM8e7fME/z12GmJK2HZunzGx73ZL+AboBZS8ONP8iAXsEyr+KEW3njFqSmSwG
	 yLI/9d5zgD0e8qs9ioapovGkTK0yX7oDeu8IAm6rYG5Pc4hNmtwTPeXR/dsY+GFisfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqlbyE4q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KB3DQJj2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FFC606A33B
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7FFC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqlbyE4q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KB3DQJj2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8SEw2486323
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:34:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=; b=BqlbyE4qbysVpae1
	odxEc3Y+DxzjkPTYThY8sUJyDRbJ8cWBvGo53NFtlRAU4j2Ia34KNz2igxzXN2FV
	MMGhOpQYYGzgz+bIbhbFbjxOtxBW7+oKVqRfwmPh8EzEQQ+h678Peoj/dJ1aFqCN
	p4no1VClOxeU5pSANF0WkMzOUbVBicxocWOXDgphpc3TT4PfuT6yEqP+ukT3mRZU
	0ksow6fX+kcipboM6AIuBWJUWvTymV+aw954P3oYFwkA0BLn+OcWMPnK13S3Oaww
	BoUc6hhnRICeVIiMf2hgc28opN7OgZ51S3THh2JrHgy+cQHASlQtinwv0UukA4v0
	9vqEIw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477j37s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:34:48 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3425098ae4bso10594790eec.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:34:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052888; x=1796657688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=;
        b=KB3DQJj2eAg88woHmn2a/XgIqDfxumCHbryKBZLzjLVxCiTo5ayEnXjMsthzGIP45W
         p8nLfrhoCrGiCUOg1fjmDEFdIcTbDxMUIv28Is/P+I9yJGE+IOhww/U3h5rp723Tz0B8
         xCAgGgDzuwTemX/XGhtLkz5tVu0stx4A5WSEwxKjFZdfmiYEN8eSvvuGN3sop4MKbMZ3
         2puTzqBPF5S1Api2bP57VnxIic6VJe2pcyPQ+jB4s2c+tmnmbJCf/iexPNvbj/LQC4a9
         E2b40rn7kYZwIaImb7KglMJjJ8/fKuIFjtcHTiEfeVHHaMcX8c14dMmmCXY4iJOxjQM3
         h+MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052888; x=1796657688;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=;
        b=JWkj2S7oDYO3Koz2chFqtR+udNzMnOUFhghbW+9dDK5PU9p75d/7N2GHOtd1a0jpJP
         gV/Zc0nvH78KApmCYFBMLibEfyb/KGD3r5FUBEAdfnKpvfA5646iPOpXvp2om4qF/552
         tWDeTJR9oEMS+RC9MTQyfdDUcpfYVXUATYty3T2VFEhMzNjxh4c7mB0evvyW43GVPkdF
         hoe5cUFFGnqkSjY6vGqAWfjFJC7DIqm1ELfWWmai3GL2L6VpodyMhrK5aysY9OS6c392
         +MtieAzSiBpQhY6GqK8+xpt7471M1TjHYABwWbjva5f/a1blLw0/Ifkubg+H9QyC79ES
         c3SQ==
X-Forwarded-Encrypted: i=1; AL+hErEvkjxbf4qbyh4jnDssy+xHB8S7ODPpb0mCFZZvGSBBNwZF0L22Zw9K/7kh0ExJkOQIhIT7j4XAW63P@vger.kernel.org
X-Gm-Message-State: APuU4Z+uPsK7RzM+X43ECL0cjEbVC2EDCpE8xNkLcQ/rYSN+IyacDI1i
	84HRapvR1LJCJuArewwZaSJv2Ejh8sdEjEINGcPn28LXQRLfDab+/o5b4ag+QvMlppg9QUpAx9K
	TSFTdxW5RSVgp87wNK3fcKCTgH22NvKXnEHqlIljWcTKjPc42k5KbSA9R088OgRTeNBwNYMd2
X-Gm-Gg: AZFdTZfoyOM7DAOd3JaRX8LgITe3KLwKUDi0rqqwn6UmwFKYzu66nvRmoWj7cSL5Yqb
	tOEpSe9iVofn99EkKXHK48gaTR2G4ihn2RsfpjDJHQUxt14W1DM7PgwbwJMLcduyMDiSBtiB0OU
	EbRjw1xV826B+YOw0rz7BQ9x9ytXtOPFJeOAvB6dcZYVEo8WKsqDn77iB/6saxCAsoMXe9SJN2P
	5UtY+LPM9UbEC5SwfLJi95ZeQoZC/ksLanfwhWNBlpGrOPfwx4EPi6WtC3942X0idlmYzePIqLB
	3QguALkyR5SKw7Bswn3f1udiyadO0/dquAMMrvEtq64uLZ00Q3uJPf+Z4nX7xVScEw42a6CpBbp
	VUIV6pze9OOKv79armLa65WStFHiGu8Jfsw8A8K9zh1gkoN+7gunRyaRBUkKL3ItcPw==
X-Received: by 2002:a05:7301:b8c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-384b3986ef2mr37611872eec.6.1796052887869;
        Mon, 30 Nov 2026 07:34:47 -0800 (PST)
X-Received: by 2002:a05:7301:b8c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-384b3986ef2mr37611844eec.6.1796052887402;
        Mon, 30 Nov 2026 07:34:47 -0800 (PST)
Received: from localhost ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84900184eec.1.2026.11.30.07.34.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:34:47 -0800 (PST)
From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: andersson@kernel.org, abelvesa@kernel.org, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org,
        srinivas.kandagatla@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, prasad.kumpatla@oss.qualcomm.com
Subject: Re: [PATCH v14 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
Date: Mon, 30 Nov 2026 21:04:41 +0530
Message-Id: <20261130153441.3162255-2-sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <627410e4-e674-4ea2-bccb-e1842f71fbe6@kernel.org>
References: <20261120-master-v14-0-112cfd63438d@oss.qualcomm.com> <20261120-master-v14-2-112cfd63438d@oss.qualcomm.com> <627410e4-e674-4ea2-bccb-e1842f71fbe6@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 4Vqz-bS5WNceIMJtXC8hrTSC-1a1vEha
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfXzOcMftFlxgs9
 1ISf8Q0Wp2rhbfBQhdYXinz+ggHqg+tDlbkccylw7qyzT8ZGkU6Rxqalt3RdqzuyFY712UPitrs
 bytpVuZamhp4G6B7tj8MiJ5hYh2mofE=
X-Proofpoint-GUID: 4Vqz-bS5WNceIMJtXC8hrTSC-1a1vEha
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d9798 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=_B38b-hU2ZEkF8qWUPsA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX3G781BGOK57i
 E1YxJf0Lq90J2aK4sGE5STquE6UsD28NVBPPnX3EoJvOEcAmxbvE7lUE14NDutJ94YO4Sgm2KU2
 HevY0ishk2aizAhQ5eMcj4Onn8iNA92pgmNjNi0kTlwGCymNmWoKJCAYNZ77zjtMeqiIK62DJY9
 ZgkG0Map548jIsP/7Q1gWiKtEy8f4N7pXAKcV293Xljcw3Jnmmg8n3HEjWCqIvK1TGOzJI3mU0K
 EhFIyBnjR5yK1+IQzDlibj5A4v8cGfZ4hXO4Ny+p1AOAfGJvV2soe2mMRZ167rvQaeYo8SKXptI
 SgaPtX09j/82HiMLObygM/Se7EVp2+5iEfhquyZ70988VQ3VBcUW81sodz8BZQi5rzzAAJz75YW
 YHhhGxI4w8FHLq1CJ2b2OCvEP6ijeFj3Uhhs359CGAOYJ89n9fbDZPTLk8tVpZpPvfM+Oqyxlwr
 Hu6a3mtv4M1n41ijL2Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1011 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300061

On Fri, Nov 20, 2026 at 09:58:51AM +0100, Krzysztof Kozlowski wrote:
> So entire patch will need one more revision because of triviality in the
> binding... why not making applying tags correctly :/

Agreed. I will drop the incorrectly applied Prasad tags from both
patches in the next revision. There are no code changes.

Thanks,
Sarath
