Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312368;
	b=Lr4uyj8n3PPXjEfBsfFRoNJ96NQJ4fA2hPxR9XTZP2H8SK8mkksg9fNsej8AMl/5AKHt
	 1H9AuHHHtBp50dwz8hnBBzRCboRTianXylmDMiwJaWzmJ+DZ44QPTBXIciAZzhaItGnOS
	 DDrzZsZQbcpS/zW0kBzm/9p3REvpe6ARnEl5q5NIzyhwd4VXXYvDLzlTtVgh591MQRa0f
	 DFga8c5pyBNu9HwcPt7umOfT0G/NMtAaVskWz1Ip25lw9s9B1oEXprntgV0FvotpVerra
	 bR3Up4ePLIsKCTjREYYXcD1pkGvYdu/YEdc9VBkSblmffL/kYLBara+7nN1JcM9VuMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/FgE46QN9CCuDdnzGPRoBS1w6WNjHA6xX0/9BuKmxlM=;
	b=lGugHMO1CB7tGAShpbc4vPzU2teyQaVQYeTSnXnyknSGM479vZ3/qN6E/nX+dyoEjKt6
	 EEKOlz/6b8lI7VEddST3xl+c4wWcoPy4rNK5EB0vTzzhMmhfrbh1zkdurdkLErLECXRUs
	 hT+kmF3qQ+Olgwo5eKdhKfO74roaDAa6EAhsKjRI+AI2J36qjwcs0pZffn0qy+mymColo
	 UgWLnNUGDnQY8cgIwUDK98T5WkkWQ5nmzH+18+162l1zCCLlUKtBY7x1vJWlqQXWapD6p
	 sOjNqWg3hJDB7nLgoHXgQN3eXSzDbVGX+9n8SdE0VL5K5yx1FxaUC3MhFLf0sZdsV7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1KbKQqp;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44577606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44577606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1KbKQqp
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso12204860eec.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796312367; x=1796917167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/FgE46QN9CCuDdnzGPRoBS1w6WNjHA6xX0/9BuKmxlM=;
        b=B1KbKQqpYe9/wIw+3kjljoMibcNQbQRdul10OC7BLL3YlNDuJGzZuzFGUJFfagj9H8
         yPdVaTNcDc4tJVqS1rLYAHdnzXTvWz1mC/AlNrleDODFYfA1T2T7ayg8Wnrh+2iEExdo
         GZx9RVWX33i2qxl15dcHSIF7qJJL4GALw8nY20KJy09fy4IJVjRYAL5NYkqIAJonTmuN
         7yND3WmrThA8vF2zd+3uKizGJ9l51pDd6szk4o02ae5VccQVRyExB1Xc9ao0u0MICzkq
         f80uXhZQyAgViszRluHjAuSWYuxHAdJH7IlKg97fIFwRfTcYHH6A67Cbil1BQxaBWlxl
         3c6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312367; x=1796917167;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/FgE46QN9CCuDdnzGPRoBS1w6WNjHA6xX0/9BuKmxlM=;
        b=HDJ8rG9atwgU6ySFt6ErbditUrthXKaJ3+6d3d0cbo8tJypWaoXhKWz4b5g0qgywqY
         kah1FCc+X0KcLqcd4Lw1IfGXYnYEr5+1NAerrHFd5KC3T7BPhnn3HRJjlHt/oltIwP+a
         BOcZt151Kt7szWEbMM6BldeppfiDKt17jQX1jOCGUcdu8WTbVZNwsuVO6HzXZCmTwasT
         q2iaUKYj/s0lmW6cwHKGLeNrC1W4NE27nYZQOj23d4uiEh9UU8W4Uw1TvFw04yTodq0o
         ZVNPxG5sDoh22Me7CxYJAdAq/M6tUbNjwnzXBHN/qUpfdM77QUt0RKXaItMSAxxzKxdG
         65Dg==
X-Forwarded-Encrypted: i=1; AL+hErHXE2Fy7UHTLRrRXJP3tzzWtMgC0cKbPjMGR/7vUrctAg7Uqb0BvEijGzYEhcjPNbbF+xtw89Mc1UOc@vger.kernel.org
X-Gm-Message-State: APuU4Z9IP1l7kICpJS1P/4bSavE3n9T4pCUXvpImEwFxHsgfzvpZz2Jl
	D6NFjGMjJ1m4jMCKcuPHEMnmejCQWVW9c5sCPU8wUIV9H19rPFwnm9By
X-Gm-Gg: AZFdTZd23CejJ97CzH5XjQ1g6t0aScwJmNHf+P1qgG2afATfP6XKg10FuW9BOOpqjTW
	NRyKHfyjpbCT501ZT3GQ1LVS9Y+WLPvWER10dp1DzSO1nO2bgxAiKaYtikzU+uMe7FcB48WyIGV
	2K7+nc179sOtHDBtn4HgnCwZSp9P6LvtULu4HKFxA8GFQJzL2W24+wVSfwSVAdt8y2BJRT6ALif
	Jn8wk76Bq9nSdwzGSd8kmJ/dG2+XZgNQ0+xApsRUJZwZBddtu8Bw7Np9HQM6o+SLe0t8S6mLf6v
	yR36inHT0Rw+xxgIhamGP1T5dj6ilD6raM75ytqj+YimfS0wS1zJdlMC/u5kzFaY58U2pneceni
	7M7DO6KCectgoOLbYzgsrBZYAwFtG4//RXAIGax40nQWE7AXM85uDnbvUPW/q8sc/kpPo0bvfrv
	mbCwFxiOsIUEhVuSAVVGdSerOE3mOOYaLtNJrmNX3BIKZ6C5fVCuui8Ma9WeeMHJfekJDbpwDET
	PzWUmZUrsSm7f1ydBPnuCtgyJYNde8qls+mGXkAb09aBxN6PDcx8l3AxdwY8xMQklw4T5Fn82N/
	E4wd8vEqqnczFHXNs+XydySY3PyTs1uWJ4U6RiG9WBlaT0cd5mzmdfPAuw==
X-Received: by 2002:a05:7301:e2f:b0:387:48df:e851 with SMTP id 5a478bee46e88-38748dfe917mr1050267eec.36.1796312367196;
        Thu, 03 Dec 2026 07:39:27 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm89900888eec.0.2026.12.03.07.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:39:26 -0800 (PST)
From: joonhoekim <26rote@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Joonhoe Kim <26rote@gmail.com>,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	conor+dt@kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: kaanapali: Set the peripheral ID of the DCC TPDM
Date: Fri,  4 Dec 2026 00:39:23 +0900
Message-ID: <20261203153923.157-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <sashiko-outbox-248083@kernel.org>
References: <20261203145953.1889-1-26rote@gmail.com> <20261203145953.1889-3-26rote@gmail.com> <sashiko-outbox-248083@kernel.org>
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

From: Joonhoe Kim <26rote@gmail.com>

On Thu, Dec 03, 2026 at 03:13:06PM +0000, sashiko-bot@kernel.org wrote:
> Should this node use status = "disabled" (or status = "fail") instead of
> a non-matching arm,primecell-periphid?

Yes. The TPDM driver's ID was narrowed to 0x001f0e00 to keep components
with ID 0x000f0e00 from matching it, so reusing that ID here is wrong.
shikra.dtsi already marks its DCC TPDM status = "fail"; v2 will do the
same and drop the binding patch.
