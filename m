Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736179;
	b=ze6klnnL6Jv1k7RDzULNCZb+66GcYkD6ousdFBYuDKjCVH6erWvqc7teQ8Rt9j/AmKCC
	 v7dMvURA6sYUYYW+7ln6J4AERqQZRvwguU7JKmSJ4dLcGSwcehfLIBQqu2hJMlXD3hOVu
	 YvIwBsWQEpv4s1J/mibsHhIJQIJqW3JW3ECyxvqoz5CugqJaqFvNoru+t8+o7DIqv3j8L
	 4uGPGAGk7xII1OdZs4M83/RVwfXeCZLPMdyDndJEn9kkCiWvrEGipt44sTsrCdIqfPsIb
	 I6I5PhC5bXCJNoSpn2dq8qeTzyF0PiwvRx8ZPwAPl3EJ+tz5bNLsb3PGebM1TQMS3og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EbgNHpq8DfZ1U6lok5pcv1+GtMoiJDgmsNvhvlO1Uvc=;
	b=M8mTgfjiK6KR6kwM5CGrFKvGfGFn8qak4Mewo1nNTLE1LI1yq1YKWZLhayKIRvF7skMQ
	 qRSlTEvZK19j6r+r4GnHDSaklOsy6Y6JavOxigLi5/s9rA5pYnQwxeorhU/39yH/ZbKbC
	 CDjEE80J/WyUFSevGw6fMX1F5gMejr7HZHwpE+1OmwsdBushDLUigAodPqZAqTysZOvxO
	 fiEvHKHbtig7UmaGtueYmW5SinLaUcDAXbos393YwXzUgoJAlG8WwQ7KGBol6GT1rQmcS
	 Vmw+0YvA8dQmXEd0MzVwAWl8g3dMSwCPMmIe82fZBmooJTwofivUOIbg9Ol8VU8GkuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFiYEzVQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKj3uiPR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A3B606A33E
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A3B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFiYEzVQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKj3uiPR
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DB5LI884399
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 13:22:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EbgNHpq8DfZ1U6lok5pcv1+G
	tMoiJDgmsNvhvlO1Uvc=; b=oFiYEzVQUgj4D/xEHnQ6dLughjbgZQgRNyP4hsh4
	KowzLLXUYnBmeGRf4lkmdvDc6AyzJNmfL2bpr81pMYKSIVLhAoRPRaC648svqqEU
	9wiovF6EA70REvhx+y4dTtbXGAKC5+KD7KCwe3ZruelfDjsMxKwopLXW54+cU4Ym
	Vg032LgQ80VdAART2uYqnbR2BTMTxpJCWCG90QbOfHrmWoE5rezr7B3xU43lqWSv
	a6STW/TdJeO0ihv6vyfPL+E9fF2zLO6wJBptN+f5SxMBqIkJBUA6GZsgUyb0762O
	F98yW6GM5WuWE1p7+tzrPCT5dx8lWbSuCMM9hMPuIQF4Wg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7yh1gj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 13:22:58 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso936375a91.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796736177; x=1797340977; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EbgNHpq8DfZ1U6lok5pcv1+GtMoiJDgmsNvhvlO1Uvc=;
        b=bKj3uiPRFnQijduxhb7Id1dejwc76Z73gWk/jDybWoMB0GoqE9ca3R6wYyIY3g/8KJ
         cV60+uTUefd+OCyF3avxqEYTZysWbJMEARVHp9Vvu3++ji3Nd+dGPR+zum+oQQo0DX9k
         ae88PNelmBWE+80gr1G2LEtyL9hXmBYXvQioZD0W2nEI9clGEsgqQ9/0ZcvAHyL2s15P
         XkagRpnBrrEJ7ed6s9o21RlMxL4fr71oNC3m961mBySowU7StRJCHRc93zjECw9gxfrT
         mtp8E0eKaYTPZ2eYjj2Yfp/p43e+j3TVoV4v+IRS2o7QpluIZEhqxsTzU8iuVHAx3xFE
         NS8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736177; x=1797340977;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EbgNHpq8DfZ1U6lok5pcv1+GtMoiJDgmsNvhvlO1Uvc=;
        b=I97mNf1GES4IZWp1OPnrEyMfANlKoKca5A0DNBEQD3X4VBcugRe0ZVcGeoKQrVVOCp
         1znmgj3hsP0ghDix47BUDVT6Izp/txwBvRZb1csxE+B21OVwUaN93vua5mtHkB20fRHH
         x9LMaKQZ4j2OUiV0D5ghLolEUUIKG90oCtRdXbCuj66qZYcRZwBuroFgD51vQI9WUUaS
         SbDqk4kV3FSj11f6UAbPgWNB16KShSyrfiOaDCAzZzsdpG8zHNcuj58bVzn9QJv4jz/Z
         PefQnMgzcncwkAaFCY45it1CjqlBU5Pex25zw8HX511ESN0j0M1Y7GaiDTolE+/IXYSn
         3FKw==
X-Forwarded-Encrypted: i=1; AL+hErEmS2/Yy5nm9JZK+vGrsGrtdVVzOlqDSC12lSZRehPcrScg/8InchX7GR6qeRuULY6C78czcSeiE0gl@vger.kernel.org
X-Gm-Message-State: AB4q+uE4wwjVvJIDs1OlmX3mS2JUvP2iH0KeGl+DtDrneMy5a1JnRsKn
	lCiZpX62PrbumRocFzia7grJS6uwORSfaaTMm/QFUBElLjqj4FYDXs3BnAjMcRvNWy5HhA7OsOl
	Sw0Nxw8h/9DcKDy5j58YRhxB5CJjspJrrRreyFW3yH6LkPbEbUekZyWdL+EXyxgQN
X-Gm-Gg: AZFdTZcOp5g5Nw73+fHIeGitK6H1b7o7+mTh1nfcdIQv35L3sbgYqBVaZQ3Vk72kouy
	UkXMTGrpiunz5pE98cl+KAfPK8GQc0V0hm6RLV5vXOPV7FETw2Vjo5HFzI5n0CXlfnUw1kwDxet
	w7W42GR8pMC2dJhyWnxWmPzBof9oO0GAIIezHRm0FORVSI1CW1+QdOkP3Lz6lOIKOh1vMXfdJjz
	x3Z8i8bZoR7wi6QK5jPtfzElYt+v+bZWonURB08ziqHKZdmKJGc6YWfhpQh3zz2zmIvwSCc9RE2
	9jMwxMz8UNI7XuWLs9rZECFwbwKKgMcJ+UlK1Pub7fw/YQyN9PGJdtjD70N49EnOpCpzlBZxwQr
	3ezOVwvkjfYwD+DaX3JZG4kfTDTT7hc411DLmwO4bwWDtPYfO1QJK1MJzQb9Z0Iy3iu2VGKVCNY
	4AK0G0sEhsbOvKPA==
X-Received: by 2002:a17:90b:3146:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b5e0692ca5mr11512106a91.11.1796736177573;
        Tue, 08 Dec 2026 05:22:57 -0800 (PST)
X-Received: by 2002:a17:90b:3146:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b5e0692ca5mr11512072a91.11.1796736177013;
        Tue, 08 Dec 2026 05:22:57 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc846csm4315039a91.13.2026.12.08.05.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:22:56 -0800 (PST)
Date: Tue, 8 Dec 2026 21:22:50 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings
 to EL2 overlay
Message-ID: <axgEqo0atUYV47mI@QCOM-aGQu4IUr3Y>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
 <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
 <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
 <712d794c-3800-4904-8318-f36c5384ab79@oss.qualcomm.com>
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
In-Reply-To: <712d794c-3800-4904-8318-f36c5384ab79@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX5TJd3LNw4GEQ
 okkL+2PFmO2+EwO4cx4ob49jvU+0zBAeRykePz5qQlYj2tCwvB2rde559aK80RIS50Cuzx+5k4V
 1so7C1mHCwIZLIJFXovktGjiiCbD9+hwLBTVUZKe62mKn7pp+whhRWJE+RE3cL6BROu2szup8Nl
 hST9KmNzxwOMEhNFUtXh1tTsAgfNzjSzVWUvbJ1sa3etSXs/rqWs1zxxXatYhuC8xBWkMauSLfB
 eGOcwXABXVHffeymtLQRIDiO0XKwqmatv8bzTdQaU0GWFXtLERfNFiFAZjzqGZYAHxWE+TQXuUl
 +OMVtd4Y3IKsWXzSHS5Kq0WLClyB4MZ9yHhra2zq2Irnezr2fjORuOC6mPdBQDjrZ2trnw5kDv+
 mFAaITuslLQvzNAdLYkAA9Bkufg8crxG9T2mwt8MsBftn7arlHMz/0/Q6oJw1CQJxu1HrAZtQoz
 FbaMwlfUBns6AIDWxFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfXx8gdFRjy+mSq
 aSJ6RhBiSToc0trfqK0PGy9B7YPlSPu058GM/F1S8rFD2u9/Hw5A2HZZUm8U3J0ALjA2YZMJQKh
 DrMddqlT+ThUmZENrZ7ReI/lHNI2d3U=
X-Proofpoint-GUID: m-GZN2ND2EDB6T3t3RJi171U_-t3q5-3
X-Proofpoint-ORIG-GUID: m-GZN2ND2EDB6T3t3RJi171U_-t3q5-3
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b1804b2 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=M4rgeyPDLdse441410cA:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046

On Mon, Dec 07, 2026 at 04:35:13PM +0530, Anurag Pateriya wrote:
> On 12/7/2026 4:14 PM, Konrad Dybcio wrote:
> > On 12/3/26 3:53 PM, Anurag Pateriya wrote:
> > > ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
> > > Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
> > > describe the firmware streams of these remote processors as well, just
> > > like the ADSP, CDSPs and SoCCP already covered by the overlay.
> > > 
> > > Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
> > > apps_smmu_0.
> > > 
> > > Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> > > ---
> > 
> > Why is patch 2 a fix to patch 1???
> > 
> > Konrad
> 
> Patch 2 isn't a fix to patch 1.
> Patch 1 had already received Reviewed-By.
> Since the adsp1 and adsp2 is enabled now,
> I added those as a seperate patch instead modifying the earlier one.

I would suggest to take a different approach, adding an el2.dtso that
can be applied today, i.e. enabling ADSP0 and CDSPs only. We would like
to get a linux-next kernel/dtb that can boot Nord with open boot stack
right away, instead of blocking el2.dtso on something we are uncertain
when will be accepted.

Shawn
