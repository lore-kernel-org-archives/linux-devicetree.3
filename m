Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269758;
	b=bCPtrArW35RlG/Wtnt7q1gZzFey4x9+C4JnTn655cQeGZhzW9vKZMnI8mfg4p26++sKu
	 zH18wCu0Q9mPdz/MP3KPhlZKsiY28mUt5ziNA8XRfYvfgyl/OUTtea3068q3yEcKyanjw
	 M1rccA6Ou3glu0sCGkBJyx3aY5o4HY/4H6IJHAWpl274WjEYxdK8Th0oovLNWmnW3JyZA
	 hSkHGUV8J6GW/PEYgIiglXUinJv6qHfVOUZc7QtbHieB5+nliybZjskAYrMOFDgE8054L
	 keeb99QU7HJCLmYPKJnTlYVaJyDFFi7JHEe1KJZCWsDOy/aFRQSdPRHiRk9AejBHGEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269758;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lFEgtlQ/g5QpqxYmBeyFgsjfqHYK6hRzrU8WckJsLQQ=;
	b=2u5JeiGJljK3JS/rRb1+Wndn8T6+mEzYa3Pi862RYjdlizOwRL7+1AoOC80ffwHAgTdn
	 mVAXPUUs4en+pLjoOf85TV17LGPxuFF+DfvsQwG55Wv07TqGBSoXXFnEI5lqvw+fjDean
	 ogB9oRn139WqCn1fSnQB5rqmXE4uWRAYgDETQXE8iHfAimyFWgQqTMJeEJ6kWa0tY/nKf
	 9Piy3GLxIpr8QLu3ch1YQq5aPnGD5AfBtQg/c6BeQWPbidtHkdhxPlkcinqzSPGmqUymJ
	 /60PkYheI+8le+u6DZQxCvsqjNMrC1s/yQFllkE1Yrrlxc3/wu1dG7302ig2cIBXM1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmbV34e1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248B660A2620;
	Thu,  3 Dec 2026 03:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmbV34e1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8321F00924;
	Thu,  3 Dec 2026 03:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269757;
	bh=lFEgtlQ/g5QpqxYmBeyFgsjfqHYK6hRzrU8WckJsLQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GmbV34e1UiI3iCGBLtpZUyfJT+fZU7ZhLaYx4sA4gLWnLSvj9eydtk2Z8M8SXPW0w
	 W3WDbSGLShFdgtD4JjHSOz/jbtWAy1cZYVUFk/vbdctpNfPZ25qWiRY0MokkbZjSJk
	 FbA1XK6CU6gObnUtm5FcTL8OF8EAX2CWzmQ86qxPPux7f2KE55nJz4TXCrpwcBsq3m
	 C1p8Ew4vQjtPnQtBaoKdnDcWhY4nZkifUeqjcY+1vZ39s81Fgopw+v9Jli/w33vWEu
	 WDa5wjFhdfC+iATzgMpE/WymssUMxxinuu9txWMILFAuv4LsUDLuZuJf7XZdX92RTM
	 ILncmf+MFHXTQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Bharath Kumar <bkumar@qti.qualcomm.com>,
	Chenna Kesava Raju <chennak@qti.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: maili: Add memory-region for audio PD
Date: Wed,  2 Dec 2026 21:48:45 -0600
Message-ID: <179626972558.564856.1444608531783241850.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123-maili-audio-v1-1-7dc0152eb70f@oss.qualcomm.com>
References: <20261123-maili-audio-v1-1-7dc0152eb70f@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Mon, 23 Nov 2026 11:13:36 +0530, Vinayak Katoch wrote:
> Reserve memory region for audio PD dynamic loading and remote heap
> requirements. Add the required VMID list for memory ownership
> transfers.

Applied, thanks!

[1/1] arm64: dts: qcom: maili: Add memory-region for audio PD
      commit: a9b65712c9edbe3afaecd1cc5dd551fe531298e3

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
