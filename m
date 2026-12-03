Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320475;
	b=NxnSadr8osm26mc+V83w6cBvPmEej7CZcB/WEzGDmDRFunZNppqk+DtxCRYVMlqYdIAO
	 zfgq21fau+SXWXiv7HjVka29wCbc2xO3S8l12TGmWOURaeHI5bjqO2fnGaWaXuJrKYjhd
	 aFDySknyHah2BzTRfUaH+bJMm7/k8bReCED5QR4//lo/oL8uFFRzTG2bzDjIqQdSBs9xj
	 mfpcf4RsK8+ZSvAw9r1zwHHcJhyi3O+6ukXjlJTnZWyVfMdrTk+cAd6jfvq+0yda8m9Bz
	 0nMnlykgDw6mhgHJb6rfCOhmENS7POSUyD/wJL4TqvpNfhpa7arf8vvKp7Af6/i/YKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=;
	b=jWnwIdIkizOXbLyz4R796ud6MEkpdEYo1PnsT9miT2plGiRXEFOFy9tPcz4QO14XAWHO
	 F7jqhh1GOIY8/AmZLcpfE87u6yQ3J9rwvhE+9kuKF64GS3I3e8NVIlzurDj1siVCimVLL
	 6FhIoZ8QJPQpU09k4HiSM7Eq3rWAFBI00OoeKcChThuDuZBzlL5+M8j7RugJp9NOAtAJI
	 dk4VuS+ez3SguZftCULskmtRTcTVeoxAviMAG44e1XOOS51s+3F42zZCglZOcThybAvNO
	 WH/PF+NR5SEeV1ciToA3RLSRnQ3RmS69uP/cruSR7cO8ahxq0bsQw0+ASkKI/6k2M5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhfezbor;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QO5DXdp4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72342606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 17:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72342606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhfezbor;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QO5DXdp4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmZn13830299
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 17:54:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=; b=bhfezborr4ItBNkn
	PLRZyrton3VR1cXhhxfOMKngi2Q98WfVztX75NUyxuJuubq2xiKKqE15K0WToNxP
	s7mpRu+fHCm4mu2nLPmq02HcVXC3H/0JvUASrjUJnby+7twKegbbUh0xYUmTgWy9
	LSzUBZ0ZWgp37Derf9rjpTFYRu5NxnldJpbVcyF49aM8NSix8bf2+tocqcMYZHof
	q6SAM453RDhbzX1cyucFYZuteyuEXaUp+sX/PQqdICOoOg0GWJNHMMYjlVj8sXiN
	nFCmjjXcCchMXJnynxgkV1U2lkFOfCsvxyhtyS742T5E299JblsOz7JtAyBDAct5
	h4nDJA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g42vn3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 17:54:34 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386177b0516so11069649eec.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 09:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796320474; x=1796925274; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=;
        b=QO5DXdp4XNJqIOxwpdHsN5nm8ufnQ1z4+XLGWgPfv8UH3cHRwlFhW1a152EF62JBwE
         7c0QdIN0T6Syw4MfykKpFMsjc+h/3zKGUG51OHaTkmJYD5moDygAK+aabmeFPGE2AfSs
         FKp1Orh+R8yoYiI1GBRWI2km6c3n/IWnPnWNLWAjAvkkICFT84EH19pWmu+DMBByQkMP
         m8PrR88XKO+wmNO2dyFM7+8azCXWPUgv2muANVYsCTvdlIwZBnMRLsO7CuQOqZcQ7YCF
         BD9R0EuqLKzxg4BZ5ZT4aItBdGttDzx30/NzXL3+d0PYL7BRvVR/flN6e32L65QtBgjb
         KF8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320474; x=1796925274;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=;
        b=U5z7BATSQthM9DsCjEWPr7N3IBeoMGLVaRVi2CM6RKSZd4nG59TwWmbcDIAoFOYKi8
         v/DIA4HCplAkNZzx4OpBTyzQhsPrTXE6OrWqJ2ZvYMLq0V1ZO99sAZl8w1VIf49TMPxb
         cJo3hEkiOYvs7FxpA8HHIPI3wChGKwscBQQTzru+VgC4jsy1fQYJAmSbR4ZuIxhjdeU/
         EYSgjYG9g+BiymUS2fvMMxLqiMY/1tyP7cfTqNaDFWu3NWvaLzAvxBH7XhbjtEduHAmB
         I5ZjZa5E0gwkc4Pgo0+9Y+9QBw7L4E8RtxdWQBQyW1BhTPn4RLW1feOVMZ0SY+aAVIk2
         +sbw==
X-Forwarded-Encrypted: i=1; AL+hErHQLAu166r64OZAfO9wMZ9g3IRlDtgMovO/ohoAAc+Gv+jZiFCtv0XVhPUu44GZ7iK8JfRYvfSUpnmR@vger.kernel.org
X-Gm-Message-State: APuU4Z+UACBiZhu7Dh/2IQgHaXxHQweCPwHl1VvQDXEEFInyzDUo7KfU
	n2z7bWKNG5xwv3otZhO9DEI7sqJw8rd7UsFhnsyrkWmf5WmeoydPAxsjoyBWRrbJLr8EaZKbu7H
	q3i5UKn37CDd7pFDQE5n/1CBokhGDj8p/ZXm8W9YQniy7GK4HUGUkNPiHeIRTle/g
X-Gm-Gg: AZFdTZfWiownPfiqb73QCyit4MR9v6w8NPc0KJ/v3sLIJWicZrfBglzicmJEx6HBwOM
	ocKPSZM2shVAGoqDx17vnOl9ikAsMEVyWcM/c9onuXRjK87jxkP0vtDHkTiOV6vX+yi6Lexws5y
	yPzGVK5Vt8MvC7kRRfocsvPZTIccrjhPamfDBqGKTbnyNJbDkP8V7/I9LCiPWVgoGFeCDbp84FN
	De53ZWfw+5fSlHfRvMhNvc87bWjGY1LAnU0ePn4uExsD3EkRjW09Nq/N2QaHIM4lhiV7n52fGJK
	4+rGqHZsWM+EspbGFbHw5AoY0Al0WWO7P5fI1gtCjokRknmx8xEQ/CqxznSYsviOXtj+1Y7dU97
	KLaB2FtLYKv53hr0/BFrFwUBXm9IDBdyAax63/nBtcyxvx2wI7Ib14sLa3pPF7LhTp5k=
X-Received: by 2002:a05:7300:cf84:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-386ebc53ea7mr20942831eec.22.1796320473841;
        Thu, 03 Dec 2026 09:54:33 -0800 (PST)
X-Received: by 2002:a05:7300:cf84:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-386ebc53ea7mr20942799eec.22.1796320473150;
        Thu, 03 Dec 2026 09:54:33 -0800 (PST)
Received: from localhost ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm90552149eec.0.2026.12.03.09.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:54:32 -0800 (PST)
From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, prasad.kumpatla@oss.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Subject: Re: [PATCH v15 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
Date: Thu,  3 Dec 2026 23:24:30 +0530
Message-Id: <20261203175430.2640854-1-sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <6ebd7ef7-beac-49e5-b24f-0ea1d6a2baf8@oss.qualcomm.com>
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com> <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com> <6ebd7ef7-beac-49e5-b24f-0ea1d6a2baf8@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b11acda cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=idjqLwiCjBA9pFW0ahoA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MSBTYWx0ZWRfX/n2c8x/E9HYF
 Yu4fZhIgjB0ORKBqinsKm9+GPytcQTon1RyMGA9BCsHaFItFDu6OdtQqdv8n52skUTNkUBLsku1
 O6/YMNAmMlqigt56WlxlbHUH3/p/R/wCIUvOzfaundcSnM+O9VHwjMtNu5Kh0z8o9wGeKMM3mQi
 5KUAii8my9Pnm7qvq+5fiiNIpMKeQE8+08wiFMAzY0BVKTtIxa8FLWrjZ+pk81dvzxx5vtjDqYk
 eMVIIbLU/3i8ywbpXuricJbqGfkzG+bOXXIZnEcaCkXTXfY3XsCRMKh50vWy97Ux3zjmxtJtKOh
 pgqyxVdxqIl6ACAixVgf8UIqwsYtimVbfVwWFZ4dYMtpH/z78ip6c7DlQyawG5NpSmj7o7z9oxI
 aS6aFlJwW0BySyazIy9Ou4DtbXkhjQFR069w7u1L4Fid4dJt5zaTEPsGnBzqOKvjpKxPiRtkL8T
 hUjECwRyGKL/4oENT3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MSBTYWx0ZWRfXyAsGcZMQr1/S
 C5ZKh1iWGcNi5QYqaMOV114P7aWBx4857Wq+eJZEUDcXUq3ppr/T2HMkFGzVozy1T5/Zww8j+GD
 yzy/T5X+1AvrLFzE0KtzdeRRNfJLWO4=
X-Proofpoint-GUID: Ch0huEEswEh6vd2MQ2haXnjKuDYjGG_I
X-Proofpoint-ORIG-GUID: Ch0huEEswEh6vd2MQ2haXnjKuDYjGG_I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030071

On Wed, Dec 02, 2026 at 07:13:49AM +0000, Srinivas Kandagatla wrote:
> s/lpass_heartbeat_pulse/lpass-heartbeat-pulse

Thanks, I will rename the registered clock to lpass-heartbeat-pulse in
the next revision.

> Pl get the data here.
> data = of_device_get_match_data(dev);
> you should never have this error because your dirver will never be
> probed without the matching compatiblity.

I will move the match-data lookup after allocation and drop the
unreachable missing match-data error path.

> may be just add err label here and goto from the two err cases.

I will use a shared error path for the runtime PM put after
pm_runtime_resume_and_get().

Thanks,
Sarath
