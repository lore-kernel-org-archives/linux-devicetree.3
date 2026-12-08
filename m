Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740220;
	b=UfAL+WpUXq8Fv/xg2y4fEqNtcREqAO7/c6/ar+uOP2ZSSCbgHkD6VtP+/ycaJ/tNnSxU
	 JvhOgKRQ+C7a24QjK133GOQOItXjeb+LMFRu5JcEyEsY7l3MQmO6XlFOJCs4xhNMg4BBW
	 fpyjfen+N8JgIKUeYsBzrpR0z5jqMMbica54mF71mMxzCHW4F8YThmNPpAHHemSidYwtI
	 d45JWoTWpS+mDBUgknDv+jznTLhnuBmSkO6lfl0uKMpG4mPRAeV3MfRFAjweL81TD4b5U
	 MCJZLrV9WX3PLa2gvu7pYgWv+EsbbGvkkjMzOj9sQgXpc9TKikGAqKiPenNtCx+OZSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/6zKHnzSNwjUgru5DPqkHmqvEpI9nPf6bhyrsm8denk=;
	b=MD1T1oCvAK9DXXeQHFEvJKRtQl3Cf5VIxcsGe+mIiCJlNIWs612HZ3jAlwvLEXcoasog
	 i+BT3vKPLb3wybFWsO/hIEgmR/51EbZ0m8Quv/7GKegqb8SYWPGCYWhdO6fJoEtg2k/xA
	 n55P/AwzfD8Uui/RVwtZRDdfjz+aWUvzCRfc0OurhCt163hryU+Z/S3+UcfzMxQ9E4y/g
	 X9W0Q5c94eBySwYfFj8cx6ruUC/kiTkZ9Y9/KiH1r3lhY+AxaSsv9/tyhu3nhEpnKu2R3
	 cLFqJooeqYWL0j88bOJdZXkwRQOCVp2rL5CfyxO2LXgAWUKdqSxRgLZEnxEQfmVU0BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6zubu2D;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92533606A33E
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92533606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6zubu2D
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so1081850b3a.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 06:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740219; x=1797345019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6zKHnzSNwjUgru5DPqkHmqvEpI9nPf6bhyrsm8denk=;
        b=y6zubu2DzDsE+Ly4EGFvJe0s6McQUzGxsq/PulB8Hg+RHvNZLF4q4XoqOF7/pe5DzU
         CiQC6mEKrWhQAHUW8RHR3l0lM/NQ6Zfdlx0GqUPSg1XLF5uxoDT4Ijp6G6IlSR/2vw9/
         IQ8MGmL3755s7uQNx7NO1dXZx48wsHfJUknKSWIGCeokMuNGB1f244IKrFNUkDdEJQYc
         T/0+MxGqURz+lvamaojMoFe7ZRYuxPX0LXOED47cy+vW9MnS54HoqbdRtTW5lhj3SmtX
         a/mmhRaY6NNcKRF7oOziRcekF1cTavF+zPghr4OU4T5MyNXRRNGfPr+yq/T6tKxe5vqq
         Kjjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740219; x=1797345019;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/6zKHnzSNwjUgru5DPqkHmqvEpI9nPf6bhyrsm8denk=;
        b=v6P3n+xK0WezRYoqlJgUoxMnZ2Ix6sPIHj/tvpAqJJzGV0eoQ3aFLjUIF3+9RlQdVe
         5FoBlKtwjeOyMumLCCd+wRpwQf/4pxOXY9AeulT740yJqCAXCvyV14711Iv7yPP425fT
         Na2eANxdVoQ3KUt0F6TXuQz50gbZcuV9FUMk1cQWq0qzK1FYDc6ng2cgT3gfFRFS1PW8
         Ap2V2tE/+K1r+p6WYfh9BM//AHR4QhlJyfjKg69wUNVfAcxs2UPynQBF4MzEDRG77pZ0
         j+TvzmyuZ6nQySocb6pYlH/lOaeSN+pXCrtvvrlEKfM3V1zP/j+PtF/E1J5lmzObWh9h
         eeNg==
X-Forwarded-Encrypted: i=1; AL+hErF/RW3ECFe5vOqW0AKrDI6w5KgX5Xbyp2nHu6lW5YmZCtulq2vmvYC4ZEO1eg6aWLcubxfyuja9IuHF@vger.kernel.org
X-Gm-Message-State: APuU4Z8hb8xPn4OOa0+TqkkLB/pASAFIfeiuVu/YiawRyFpaJTGtCKaV
	LG4YIAqevGCKV7WvBUeK5GkoFbwHK25novS+oIdnZp4T1IPAF5wBh+QH
X-Gm-Gg: AZFdTZdl7SVwow1rbLNyHXSANMACIEcVJZ0llk9uRu7PIhaPWWX51sKpJlcvQKf9k32
	eruNAQWUsJleEqVLGgxsrxYkdNHNtsbHLswxXs+l5QGbucadyS7lsofVWDj58uY5WyCBoT9YURh
	4HLAgZgdx4im8a3+H2Xi/mP06Bytkp5D5dHwyRA5akLAZl0T5Ke1XRaCGhWyv6qcucfjCrSaBlE
	EFKDoM8p8DUkHMp/CvqfLlDr5EHCIWoV12oN0l5VNounArljcNO6cAtZ37drIrS/7jUz/46Jhhe
	Webc/881rKUq1efCdErv4yc9be9YS1AGG/M8L90fX2KHTe404lSmZRsUTClCgPyli8g00fvvE4Z
	LgUrwBB/V99Hvw03BYwP//Ao47JqylzxU/W0XhHpr9h/gz2bo5btRwuKoDKRqbonHzm6HCd1jue
	yGiXxVsGaCTF8lNQaPANbjR6GdyJQz6fZ1FpMAoDym74bjGts8Lc8YqTbBpUsxQDAM4NNSPxWMo
	tKvKMspClduPNiUFVb0oHxuFaZhqtCeI/R9WInIwzw9LfGS5XLkiM1JDsG9W0BxpIfwxpj+4oPd
	O5wpIPaaDFE99A==
X-Received: by 2002:a05:6a00:a256:b0:8b5:b676:4a90 with SMTP id d2e1a72fcca58-8de2a98ee7emr11856903b3a.2.1796740218688;
        Tue, 08 Dec 2026 06:30:18 -0800 (PST)
Received: from [127.0.0.1] ([81.88.147.213])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12eb05d3sm8068242b3a.38.2026.12.08.06.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:30:18 -0800 (PST)
Message-ID: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
Date: Tue, 08 Dec 2026 06:30:18 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>, Srinivas Kandagatla <srini@kernel.org>, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: sm8250: make the ADSP remote heap no-map
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ADSP FastRPC remote heap is described as a reusable shared-dma-pool,
but fastrpc_rpmsg_probe() hands the whole region to the DSP VMs
(qcom,vmids = LPASS, ADSP_HEAP) with qcom_scm_assign_mem() right at
probe, without allocating it from the pool first. The CMA pages stay
available to the page allocator for movable allocations after the
hypervisor has already revoked HLOS access to them.

Once memory pressure makes the allocator dip into the pool, the first
CPU access to such a page (e.g. folio_zero_user() on an anonymous
fault) stalls the core for good: it stops taking interrupts, including
pseudo-NMI, and the other cores pile up behind it (RCU stalls, "SMP:
failed to stop secondary CPUs"). Nothing reaches pstore.

On a Xiaomi Pad 6 (sm8250) this reproduced in 1-3 minutes with a few
browser windows open. Bisecting by disabling DT nodes: all DSPs off ->
stable; ADSP only -> hangs; ADSP with its fastrpc node disabled ->
stable. With this change the same load ran for 2+ hours, including a
stress-ng vm/mmap/madvise/fault/futex run at load ~55 with CmaFree
down to ~2 MiB, without a single hang.

Make the region no-map so it is carved out of the linear map and never
reaches the page allocator.

Fixes: 531ce288b6dd ("arm64: dts: qcom: sm8250: Add memory-region for audio PD")
Cc: stable@vger.kernel.org
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
The same pattern (reusable remote heap + qcom,vmids) is also present in
agatti.dtsi, glymur.dtsi, kodiak.dtsi, sm8750.dtsi and talos.dtsi, while
hamoa, lemans and monaco use a fixed no-map region. I could only test
sm8250. Should fastrpc instead allocate the pool before assigning it, or
refuse a reusable region? Happy to respin either way.

 arch/arm64/boot/dts/qcom/sm8250.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -867,9 +867,8 @@ cdsp_secure_heap: memory@8bf00000 {
 		};

 		adsp_rpc_remote_heap_mem: adsp-rpc-remote-heap {
-			compatible = "shared-dma-pool";
 			alloc-ranges = <0x0 0x80000000 0x0 0x80000000>;
-			reusable;
+			no-map;
 			alignment = <0x0 0x400000>;
 			size = <0x0 0x800000>;
 		};
--
2.47.0
