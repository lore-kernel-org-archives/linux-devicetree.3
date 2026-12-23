Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033562;
	b=Iql3z14hL6qr+EnuQPzy9WzPi2Rx77o1Sjs2FoycyZLB+a4E+QTJeBhRrm07QdN5hz0L
	 DNEJfFXVCkvYBm8xsJrXEbWv0KxooS0p0He+3Qz8Lz3M2OYfqwibILsxj5ZiZA+exlQDE
	 UZp1xIWzRI/Kp19fTS7PmBnJf+zROA6FfGsEpdTLjiGhHAYzJOQimT76++Nq/mBnY1MCz
	 QyE1AAsf8mEZlLPzNGaGnu4/pr4MG8CMF7d2zf80GWyDdrTIQH1PXtnzn1dgv9m/kqY7M
	 nwnolMSNnE/pHxHN3j3nOYL9DNmXxn/aBTcmydC6PjBDKSwvJG8e4n+o/0b05YdkruA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
	b=VfM4vOiseM2nTm1O88gYCID+HHznpfYwgwnjR7/OB5DJNZX6klkdn8FwiLWSK9Dhjn07
	 +lZQOyGrA1VePs9TE2xncE+FIkKcQ3gWMqCSyuSVZ96Pn9+q4gvc7oftp9S9rpKVGbq7Q
	 Zz9xxk6jvlz02F+B7gfQg35Lj7U+22FG39CKhmSZbLaikJOYoq3ocXDNFbPDPhFiDbPka
	 Xg9tpuDhUuJXvCRqnTCVbncWrhGFxgW2tq1Hr9NJPGtVu4xf+oBijc6p+EGmRuGNK5VD6
	 FPBFLIQFlhfiGZ+g7Vjmvoz++qkw6BZlixFgFZTc1VBC4bmF8aQla2zeeuFLqsnevCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU3czHt8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3LTUKbA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5368606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 13:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5368606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU3czHt8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3LTUKbA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaNKm2740536
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 13:46:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=U3e5Dbj/zqgQNTQLPezCf9ZK
	b6zxL7GCfL5fecP3dEE=; b=OU3czHt8NhLqUCTlzmgrtddDshBEbByP3SeBx/kt
	3qsP3tIekYFuczKJXd7FFjTOQ7IOMwRnUb6ouep2PYVMklAfvR7MdF4AHldOPMGm
	Kib9VlOsyeSCKND0ckwuHVuN1EE/iEc0TtRvAosz9jMOVWTfd7+N5KeHGvCRyRf9
	NhrUY07u+or1SSGs9TT9DD3zpGAQ8gKlnaIzHROKFU5XEsjNe4lom0KE/LoTWMd2
	EdRGmqDhxMnJa4d85bRaRXfftdXGNUxxl73xQD4mrRZLwrwG9lEOR4vrYKLW5fzD
	E3enikSjw+ir76w+ELL5+SUx8UlSnwXhyMLs0CBXOI1Evg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwacbtut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 13:46:00 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so355599085a.2
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798033560; x=1798638360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
        b=N3LTUKbA+ex4ynatxMyxrQdovxrPL3zwZej5jYrySuZHQDaBvh9Upub5pnFVnKRZ6K
         jXodBHl7IkAdDGHU2f/GyNOeeJrCIw2xwxuRxfvzCEe1G6+eAKy+leEuvs6YMBvnB6q+
         cQKA/jHs+ThsyCJt2Wm0pp3LeyM+x0ibnh0pFes1KhP3bsEkAiCXqWclwTWrLiOKKMj3
         KeIitLueLoEnNHwK4QTRZ59GJXXI+3HBt1KQDAegDIKlUHjDs9tZZgdheYNG+CW/gLZB
         muEYc64CTQTbh7dFY88bumuG4aMXt4vRbDViMXjjckBNS8OVuRwPDlL+LTj+JLGAdVL+
         R9vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033560; x=1798638360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
        b=XJUaKNJ+U89prE9BUemraCVz1StSYBNNksWVKQGzaKHIXs4FkTK+KKF69n2hDEOfbT
         nURNasqsPtZnAOM1HyEnHPXrAfYfFPCbCA+r51ij0fbbzqesf1F2yh3hRh5V1dZIy2jC
         SHsCbFhDhCM24iH6zWg+X+S8YlrBsCUPrmGPCb43R7lFnQBoZFUZ+S5UazzYKxs0S9La
         6h240a74/W4abzaYfRCZLVBYth5uiqZqTla56dB66sF2badA6MBJmI3vvZFm5EaMe+43
         cq80wzrJjZvVYhuT6u2FnxqMIwOmO8wAmWEET30rNUGsFshiFxi/uuL6soW9no1Lw+z3
         yflA==
X-Forwarded-Encrypted: i=1; AL+hErG+82FxCCuReActZioy/OepE4zkd1e4Wj6Q1RrxyCbcziXcX0g/SlDZJ9YrR4HlURKzY7Y2iB5hnbGj@vger.kernel.org
X-Gm-Message-State: AB4q+uFrnMOVljSP6//UCw9pCcbYW4zzNyyJOzF7ujSiyb0ZAJ740T5A
	SYL7kFyNV1mOpV6URlMKYdaGEohzWBRhYawFGpmTaisfEc79pyWQ0oJmsLTfdkTfAv/ZQCdW0hE
	Gc3+XeptbGV/xpV63l74W/0ilQOIyF76SrLTPnCPIDl6UwwikgSvpNX15nxgdO1YA
X-Gm-Gg: AZFdTZcsDGDITeIAlHvq/mKVnfXPHpFaQ82smszl4rHlnfv+MZkeMczseCkSAB7UJd+
	eGQhrfyriDincOmXNGqumN0vzwtmt/mGU/dVW6fPEyyjOYnT4mN0y+Ebk/7x2CLB3vBRoZeG7g2
	iEEgbx6YqyQFf+DI7miWIkn7gM3S4PDrbr5VMLMQml8RiXQfHw27SuMJMRepZIUoyYgmexEvjU9
	9jDGmJQ/yjnQH45KpPru36KLanXc7kVAfNR9benPguQn3mj9st5nw0Zk1psI9y6/iDdTCXCwHGe
	kT9NJx0FojKJrZOdUqIsJr0vIlmvxqubu5sS1i1JANpyjWWbTcJfr+B7NXDY8rvUGGcXN5gvfFx
	dwrio+L/f9fdYU8k3g7K9hUu+86vUhlfRdzv6I8uyHPjNGWdBk4E3zcgAthdeiGG40TjA8IZ8lc
	ql70MDsB8AR3HVy5HyFvvEpK4Re2mefrc6hrGOA6rsYJRNN0dacUEMx0TEM6NT0kWet81zUomD
X-Received: by 2002:a05:620a:45ab:b0:949:615d:c79e with SMTP id af79cd13be357-9562be12230mr1007653585a.53.1798033559752;
        Wed, 23 Dec 2026 05:45:59 -0800 (PST)
X-Received: by 2002:a05:620a:45ab:b0:949:615d:c79e with SMTP id af79cd13be357-9562be12230mr1007647785a.53.1798033559237;
        Wed, 23 Dec 2026 05:45:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada1c7esm31816711fa.8.2026.12.23.05.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:45:56 -0800 (PST)
Date: Wed, 23 Dec 2026 15:45:54 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: EMCP333 <emcp@enser.io>
Cc: robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com,
        joro@8bytes.org, alex@shazbot.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, ulfh@kernel.org,
        luca.weiss@fairphone.com, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        m.szczepaniak.000@gmail.com
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on
 MSM8974
Message-ID: <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
References: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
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
In-Reply-To: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
X-Proofpoint-GUID: cg1uPF-aY5mHkY9dhXRr-MRe0gAnKB7f
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2bd098 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=URf5bIb_Zgx59AVafXUA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfXx5uiPoK+t6FA
 XzxMhwi4km8+PygqC693a6ppAF5dXonYEVYC3sW8FHlFMUSTcvsqTv6gCIapIeziRPxAr6cTYZo
 sSqenFfC7lyqMAz/ou8dLdB8o2CoUVBi05lYWpmRFzH9aiTQ5qxddzFFOUnuRKjWyBB/27LxIIB
 ESskwQChZUSzwbUXqfH18fDm7Re1CEd6dUw2vlZx6G/iS4vxX/UbFZup45ydVBh100wJf55w/UQ
 wxLlGLGDz/j1gY2lXYuF39Hpukg7FEBJW70GaSfKe7UH3DlnolS6RS04LEfYX7dA8cDmwhjMpOQ
 1cczuQyyYHC6m7u/YSMOEurf/ErTdUAPUwwwFykOBwC1SiAO64XdBxP6z3VgZUpXN4kDPKGCUi5
 1G0JUoFZO8MV/DnV6p4lY+t8qv4rk0uZPBavpuADxfiJQPEM6EWJDK/7NV3DXCcI8nTofDOxq2P
 8I1uDv3rUKSkWII4ymA==
X-Proofpoint-ORIG-GUID: cg1uPF-aY5mHkY9dhXRr-MRe0gAnKB7f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfX3y9xTmLRT8BK
 h9wDr7yIrv/Uss+ipAr8jsAIJ5UPfV2kGIcTW9g87DtdKjPVbOmU3z2b6/lKQaI/GpoK836EuKR
 Clh0atYxyDGG82tSG0JH3lxrYN6C/0Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230052

On Tue, Dec 22, 2026 at 04:08:06PM -0800, EMCP333 wrote:
> Hi Dmitry,
> 
> I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
> with next-20261221, your a3xx CP series v2, the GPU enabled in the
> hammerhead DT, and some unrelated Nexus 5 fixes.

Thanks for the test.

> 
> Display works: the DSI panel comes up with fbcon and a Wayland
> session, and it survives s2idle (with an mdp5 resume fix, sent
> separately).
> 
> The GPU works through its SMMU, but hangs under load. 30 second rounds
> of glmark2-es2-wayland at 800x600:
> 
>   glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
>   glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
>   glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)
> 
> The GPU SMMU reported faults on two occasions, each followed by a hang
> 3 to 5 s later. The first one:
> 
>   [ 1142.074228] *** fault: iova=         6fefc00, flags=0
>   [ 1142.074285] *** fault: iova=         6df9640, flags=0
>   [ 1144.944635] hangcheck detected gpu lockup rb 0!

Please make sure that you use the latest Mesa, there have been several
important fixes for a3xx in the last few months.

> 
> The other two hangs came within 12 s of the second of these, with no
> new fault. After each recovery, adreno_idle times out:
> 
>   timeout waiting to drain ringbuffer 0 rptr/wptr = 0/1682
> 
> Runtime PM seems to make this more likely, but is not required. In
> earlier runs without the a3xx series, 6 of 10 rounds hung at 66 ms and
> 0 of 16 with power/control=on, but another boot with power/control=on
> hung twice without the GPU ever having been runtime suspended.

Interesting, I'll try taking a look.

> 
> I have not found out why the GPU accesses these addresses. I can test
> patches or collect more logs.
> 
> [1] https://lore.kernel.org/r/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com
> 
> Thanks,
> Erik

-- 
With best wishes
Dmitry
